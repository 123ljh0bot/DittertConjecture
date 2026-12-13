module IndependentVerification

using ..ExactPolynomial
using ..PaperProblem
using ..SymmetryReduction
using ..InvariantCoefficients
import ..InvariantCoefficients: pack, unpack, packing_type, packing_bits
using ..ExactRecovery

export expand_average, divide_by_simplex, independently_verify, fast_homogeneous_lift

function fast_homogeneous_lift(p::Poly,n,D;factor=big(n)^D//1)
    T = packing_type(n*n)
    bits = packing_bits(T)
    D < (1 << bits) || error("homogeneous degree exceeds packed field width")
    denom = foldl(lcm,(denominator(c) for c in values(p));init=big(1))
    levels = [Dict{T,BigInt}() for _ in 0:D]
    for (e,c) in p
        k = degree(e)
        k<=D || error("polynomial above homogenization degree")
        levels[k+1][pack(e)] = numerator(c)*(denom÷denominator(c))*big(n)^k
    end
    current = levels[1]
    for k in 1:D
        next = levels[k+1]
        for (key,c) in current,i in 0:n*n-1
            other = key+(one(T)<<(bits*i))
            next[other] = get(next,other,big(0))+c
        end
        filter!(kv -> !iszero(last(kv)),next)
        current = next
    end
    den = denom*big(n)^D*denominator(factor)
    num = numerator(factor)
    Poly(unpack(key,n*n)=>num*value//den for (key,value) in current)
end

function packed_seed(system,recovered,n;progress=println)
    T = packing_type(n*n)
    maximum((degree(b.weight)+2maximum((degree(e) for e in b.monomials);init=0)
             for b in system.blocks);init=0) < (1 << packing_bits(T)) ||
        error("seed degree exceeds packed field width")
    packed = Dict{T,BigInt}()
    denom = big(1)
    for (b,block) in enumerate(system.blocks)
        basis = [centered_polynomial(block,v,n) for v in block.vectors]
        basisden = foldl(lcm,(denominator(c) for p in basis for c in values(p));init=big(1))
        integral = [[(pack(e),Int128(numerator(c)*(basisden÷denominator(c)))) for (e,c) in p] for p in basis]
        matrixden = foldl(lcm,(denominator(c) for c in recovered.matrices[b]);init=big(1))
        blockden = matrixden*basisden^2
        common = lcm(denom,blockden)
        if common != denom
            factor = common÷denom
            for key in keys(packed)
                packed[key] *= factor
            end
            denom = common
        end
        weights = [(pack(e),c) for (e,c) in block.weight]
        for i in eachindex(basis),j in i:length(basis)
            c = recovered.matrices[b][i,j]
            iszero(c) && continue
            value = numerator(c)*(matrixden÷denominator(c))*(common÷blockden)*(i==j ? 1 : 2)
            for (ea,ca) in integral[i]
                first = value*ca
                for (eb,cb) in integral[j],(ew,cw) in weights
                    denominator(cw)==1 || error("nonintegral weight in independent seed")
                    key = ea+eb+ew
                    packed[key] = get(packed,key,big(0))+first*cb*numerator(cw)
                end
            end
        end
        progress("independent integer seed block $b/$(length(system.blocks))")
    end
    Poly(unpack(key,n*n)=>value//denom for (key,value) in packed if !iszero(value))
end

function permute_polynomial(p::Poly, image)
    result = zero_poly()
    for (e,c) in p
        out = zeros(Int,length(e))
        for i in eachindex(e)
            out[image[i]] = e[i]
        end
        add!(result,monomial(Tuple(out),c))
    end
    result
end

function coset_average(p::Poly,n::Int,axis::Symbol,k::Int)
    if n>=5
        return packed_average_maps(p,n,[PaperProblem.adjacent_transposition(n,j,k,axis) for j in 1:k])
    end
    # S_k = union_{j=1}^k (j k) S_{k-1}; input is S_{k-1}-invariant.
    result = zero_poly()
    for j in 1:k
        image = PaperProblem.adjacent_transposition(n,j,k,axis)
        add!(result,permute_polynomial(p,image),1//k)
    end
    result
end

function packed_average_maps(p,n,maps)
    T = packing_type(n*n)
    bits = packing_bits(T)
    field = (one(T)<<bits)-one(T)
    denom = foldl(lcm,(denominator(c) for c in values(p));init=big(1))
    current = Dict{T,BigInt}(pack(e)=>numerator(c)*(denom÷denominator(c)) for (e,c) in p)
    packed = Dict{T,BigInt}()
    for image in maps
        masks = Dict{Int,T}()
        for i in eachindex(image)
            shift = bits*(image[i]-i)
            masks[shift] = get(masks,shift,zero(T)) | field << (bits*(i-1))
        end
        shifts = collect(masks)
        for (key,value) in current
            transformed = zero(T)
            for (shift,mask) in shifts
                transformed |= shift>=0 ? (key&mask)<<shift : (key&mask)>>(-shift)
            end
            packed[transformed] = get(packed,transformed,big(0))+value
        end
    end
    den = denom*length(maps)
    Poly(unpack(key,n*n)=>value//den for (key,value) in packed if !iszero(value))
end

function packed_divide_by_simplex(residual::Poly,n::Int,simplex_sum::Int)
    N = n*n
    T = packing_type(N)
    bits = packing_bits(T)
    field = (one(T)<<bits)-one(T)
    degree(residual) < (1 << bits) || error("division degree exceeds packed field width")
    denominator_all = foldl(lcm,(denominator(c) for c in values(residual));init=big(1))
    original = Dict{T,BigInt}(pack(e)=>numerator(c)*(denominator_all÷denominator(c)) for (e,c) in residual)
    remainder = copy(original)
    quotient = Dict{T,BigInt}()
    function accumulate!(p,key,value)
        iszero(value) && return
        updated = get(p,key,big(0))+value
        iszero(updated) ? delete!(p,key) : (p[key]=updated)
    end
    step = one(T)<<(bits*(N-1))
    highest = maximum((Int((key>>(bits*(N-1)))&field) for key in keys(remainder));init=0)
    for k in highest:-1:1
        terms = [(key,c) for (key,c) in remainder if Int((key>>(bits*(N-1)))&field)==k]
        for (key,c) in terms
            reduced = key-step
            delete!(remainder,key)
            accumulate!(quotient,reduced,-c)
            accumulate!(remainder,reduced,simplex_sum*c)
            for i in 0:N-2
                accumulate!(remainder,reduced+(one(T)<<(bits*i)),-c)
            end
        end
    end
    isempty(remainder) || error("nonzero remainder in exact division by h")
    # Reconstruct h*q coefficientwise using the unmodified integer input.
    for (key,c) in quotient
        accumulate!(original,key,-simplex_sum*c)
        for i in 0:N-1
            accumulate!(original,key+(one(T)<<(bits*i)),c)
        end
    end
    isempty(original) || error("division reconstruction failed")
    Poly(unpack(key,N)=>value//denominator_all for (key,value) in quotient)
end

function expand_average(p::Poly,n::Int)
    n>=5 && return packed_expand_average(p,n)
    out = p
    for axis in (:row,:column), k in 2:n
        out = coset_average(out,n,axis,k)
    end
    tr = PaperProblem.adjacent_transposition(n,1,1,:transpose)
    other = permute_polynomial(out,tr)
    add!(out,other)
    scale(out,1//2)
end

function packed_expand_average(p::Poly,n)
    T = packing_type(n*n)
    bits = packing_bits(T)
    field = (one(T)<<bits)-one(T)
    denom = foldl(lcm,(denominator(c) for c in values(p));init=big(1))
    current = Dict{T,BigInt}(pack(e)=>numerator(c)*(denom÷denominator(c)) for (e,c) in p)
    function image_masks(image)
        masks = Dict{Int,T}()
        for i in eachindex(image)
            shift = bits*(image[i]-i)
            masks[shift] = get(masks,shift,zero(T)) | field << (bits*(i-1))
        end
        collect(masks)
    end
    function average(maps)
        next = Dict{T,BigInt}()
        for image in maps
            masks = image_masks(image)
            for (key,c) in current
                transformed = zero(T)
                for (shift,mask) in masks
                    transformed |= shift>=0 ? (key&mask)<<shift : (key&mask)>>(-shift)
                end
                next[transformed] = get(next,transformed,big(0))+c
            end
        end
        filter!(kv -> !iszero(last(kv)),next)
        current = next
        denom *= length(maps)
        println("independent average: $(length(current)) monomials")
    end
    for axis in (:row,:column), k in 2:n
        average([PaperProblem.adjacent_transposition(n,j,k,axis) for j in 1:k])
    end
    average([collect(1:n*n),PaperProblem.adjacent_transposition(n,1,1,:transpose)])
    Poly(unpack(key,n*n)=>value//denom for (key,value) in current)
end

function divide_by_simplex(residual::Poly,n::Int;simplex_sum=n)
    isempty(residual) && return zero_poly()
    n>=5 && return packed_divide_by_simplex(residual,n,simplex_sum)
    nvars = n*n
    h = constant(nvars,simplex_sum//1)
    for i in 1:nvars
        add!(h,variable(nvars,i),-1//1)
    end
    remainder,quotient = copy(residual),zero_poly()
    function accumulate!(p,e,c)
        value = get(p,e,0//1)+c
        iszero(value) ? delete!(p,e) : (p[e]=value)
    end
    highest = maximum((e[end] for e in keys(remainder));init=0)
    for k in highest:-1:1
        terms = [(e,c) for (e,c) in remainder if e[end]==k]
        for (e,c) in terms
            reduced = ntuple(i -> e[i]-(i == nvars ? 1 : 0),nvars)
            accumulate!(quotient,reduced,-c)
            iszero(simplex_sum) || accumulate!(remainder,reduced,c*simplex_sum)
            for i in 1:nvars
                shifted = ntuple(j -> reduced[j]+(i==j ? 1 : 0),nvars)
                accumulate!(remainder,shifted,-c)
            end
        end
    end
    isempty(remainder) || error("nonzero remainder in exact division by h")
    multiply(quotient,h) == residual || error("division reconstruction failed")
    quotient
end

function independently_verify(problem,system,recovered;progress=println)
    seed = zero_poly()
    if problem.n>=5
        exact_ldlt.(recovered.matrices)
        seed = packed_seed(system,recovered,problem.n;progress)
    else
    for (b,block) in enumerate(system.blocks)
        exact_ldlt(recovered.matrices[b])
        basis = [centered_polynomial(block,v,problem.n) for v in block.vectors]
        sigma = zero_poly()
        for i in eachindex(basis), j in eachindex(basis)
            add!(sigma,multiply(basis[i],basis[j]),recovered.matrices[b][i,j])
        end
        add!(seed,multiply(block.weight,sigma))
        progress("independent seed block $b/$(length(system.blocks))")
    end
    end
    progress("expanding finite group averages")
    certificate = expand_average(seed,problem.n)
    residual = copy(problem.gap)
    add!(residual,problem.distance,-recovered.lambda)
    add!(residual,certificate,-1//1)
    progress("exact division of $(length(residual)) residual coefficients by h")
    quotient = divide_by_simplex(residual,problem.n)
    if problem.n<5
        identity = copy(certificate)
        add!(identity,multiply(quotient,problem.simplex_equality))
        target = copy(problem.gap)
        add!(target,problem.distance,-recovered.lambda)
        identity == target || error("independent exact polynomial expansion failed")
    end
    (verified=true,quotient=quotient,seed=seed,certificate=certificate)
end

end
