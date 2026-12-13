module ExactRecovery

using LinearAlgebra
import Nemo
using ..ExactPolynomial
using ..PaperProblem
using ..SymmetryReduction
using ..InvariantCoefficients

export rref!, pivot_columns, affine_correct, exact_ldlt, homogenized_system,
       sequential_recover, select_blocks, restrict_bases, transform_bases

const Q = Rational{BigInt}

function rref!(a::AbstractMatrix{Q}; maxcolumn=size(a,2))
    if length(a)>1000
        matrix = Nemo.matrix(Nemo.QQ,a)
        rank = Nemo.rref!(matrix)
        pivots = Int[]
        for i in axes(a,1),j in axes(a,2)
            a[i,j] = Q(matrix[i,j])
        end
        for i in 1:rank
            p = findfirst(!iszero,a[i,:])
            p <= maxcolumn && push!(pivots,p)
        end
        # Reducing the trailing columns also row-reduces compatibility
        # equations, while leaving their solution set unchanged.
        return pivots
    end
    pivots = Int[]
    row = 1
    for col in 1:maxcolumn
        pos = findfirst(i -> !iszero(a[i,col]),row:size(a,1))
        pos === nothing && continue
        k = row+pos-1
        a[row,:],a[k,:] = copy(a[k,:]),copy(a[row,:])
        a[row,:] ./= a[row,col]
        for i in 1:size(a,1)
            i == row && continue
            c = a[i,col]
            iszero(c) || (a[i,:] .-= c .* a[row,:])
        end
        push!(pivots,col)
        row += 1
        row > size(a,1) && break
    end
    pivots
end

function exact_matmul(a::AbstractMatrix{Q},b::AbstractMatrix{Q})
    length(a)*size(b,2)<10000 && return a*b
    product = Nemo.matrix(Nemo.QQ,a)*Nemo.matrix(Nemo.QQ,b)
    Q[Q(product[i,j]) for i in 1:size(a,1),j in 1:size(b,2)]
end

pivot_columns(a) = rref!(copy(a))

function affine_correct(a::AbstractMatrix{Q}, b::AbstractVector{Q}, x::AbstractVector{Q})
    residual = b-a*x
    aug = [a residual]
    pivots = rref!(aug;maxcolumn=size(a,2))
    for row in length(pivots)+1:size(aug,1)
        iszero(aug[row,end]) || error("incompatible exact coefficient system")
    end
    out = copy(x)
    for (row,col) in enumerate(pivots)
        out[col] += aug[row,end]
    end
    a*out == b || error("exact pivot correction failed")
    out,pivots
end

function exact_ldlt(b::AbstractMatrix{Q})
    issymmetric(b) || error("Gram matrix is not symmetric")
    n = size(b,1)
    l = Matrix{Q}(I,n,n)
    d = zeros(Q,n)
    for j in 1:n
        d[j] = b[j,j]-sum((l[j,k]^2*d[k] for k in 1:j-1);init=zero(Q))
        d[j] > 0 || error("Gram block is not positive definite at pivot $j")
        for i in j+1:n
            l[i,j] = (b[i,j]-sum((l[i,k]*l[j,k]*d[k] for k in 1:j-1);init=zero(Q)))/d[j]
        end
    end
    l*Diagonal(d)*l' == b || error("LDL reconstruction failed")
    (L=l,D=d)
end

function select_blocks(system,selected)
    indices = [k for (k,(b,i,j)) in enumerate(system.coordinates) if b in selected]
    rename = Dict(b=>i for (i,b) in enumerate(selected))
    coords = [(rename[b],i,j) for k in indices for (b,i,j) in (system.coordinates[k],)]
    qindices = length(system.coordinates)+1:size(system.matrix,2)
    CoefficientSystem(system.blocks[selected],coords,system.multiplier_basis,system.rows,
                      system.matrix[:,[indices;qindices]],system.target,system.distance)
end

function restrict_bases(system,keep::Vector{Vector{Int}})
    blocks = [Block(b.label,b.weight_kind,b.weight,b.vectors[keep[k]],b.monomials)
              for (k,b) in enumerate(system.blocks)]
    indices = Int[]
    coordinates = Tuple{Int,Int,Int}[]
    for (k,(b,i,j)) in enumerate(system.coordinates)
        ii,jj = findfirst(==(i),keep[b]),findfirst(==(j),keep[b])
        if ii !== nothing && jj !== nothing
            push!(indices,k)
            push!(coordinates,(b,ii,jj))
        end
    end
    qindices = length(system.coordinates)+1:size(system.matrix,2)
    CoefficientSystem(blocks,coordinates,system.multiplier_basis,system.rows,
        system.matrix[:,[indices;qindices]],system.target,system.distance)
end

function transform_bases(system,transforms::Vector{Matrix{Q}})
    blocks = Block[]
    coords = Tuple{Int,Int,Int}[]
    cols = Vector{Q}[]
    for (b,block) in enumerate(system.blocks)
        t = transforms[b]
        vectors = Dict{Int,Q}[]
        for j in 1:size(t,2)
            v = Dict{Int,Q}()
            for i in 1:size(t,1), (k,a) in block.vectors[i]
                v[k] = get(v,k,0//1)+t[i,j]*a
            end
            filter!(kv -> !iszero(last(kv)),v)
            push!(vectors,v)
        end
        push!(blocks,Block(block.label,block.weight_kind,block.weight,vectors,block.monomials))
        for i in 1:size(t,2), j in i:size(t,2)
            col = zeros(Q,length(system.rows))
            for (k,(oldb,u,v)) in enumerate(system.coordinates)
                oldb == b || continue
                c = t[u,i]*t[v,j]
                i != j && (c += t[u,j]*t[v,i])
                iszero(c) || (col += c*system.matrix[:,k])
            end
            push!(cols,col)
            push!(coords,(b,i,j))
        end
    end
    qcolumns = system.matrix[:,length(system.coordinates)+1:end]
    CoefficientSystem(blocks,coords,system.multiplier_basis,system.rows,
        [hcat(cols...) qcolumns],system.target,system.distance)
end

function homogenized_system(system::CoefficientSystem,n::Int,degree_bound::Int)
    c = Canonicalizer(n)
    t = scale(polynomial_sum((variable(n*n,i) for i in 1:n*n),n*n),1//n)
    expanded = Vector{Dict{Tuple{Vararg{Int}},Q}}()
    for e in system.rows
        v = Dict{Tuple{Vararg{Int}},Q}(canonical(c,e)=>1//1)
        for k in 1:degree_bound-degree(e)
            v = multiply_invariant(v,t,c)
        end
        push!(expanded,v)
    end
    rows = sort!(collect(union((keys(p) for p in expanded)...)))
    h = Q[get(p,e,0//1) for e in rows,p in expanded]
    full = exact_matmul(h,system.matrix)
    all(iszero,full[:,length(system.coordinates)+1:end]) || error("H_D did not eliminate hq")
    (matrix=full[:,1:length(system.coordinates)],target=h*system.target,distance=h*system.distance,rows=rows)
end

function matrices_from_coordinates(system,values)
    matrices = [zeros(Q,length(b.vectors),length(b.vectors)) for b in system.blocks]
    for (k,(b,i,j)) in enumerate(system.coordinates)
        matrices[b][i,j] = matrices[b][j,i] = values[k]
    end
    matrices
end

function sequential_recover(system,numeric,n,degree_bound,lambda::Q;decimal_digits=8)
    h = homogenized_system(system,n,degree_bound)
    main = [k for (k,(b,i,j)) in enumerate(system.coordinates) if system.blocks[b].weight_kind==:main]
    small = setdiff(collect(eachindex(system.coordinates)),main)
    target = h.target-lambda*h.distance
    a0,as = h.matrix[:,main],h.matrix[:,small]
    augmented = [a0 as target]
    pivots = rref!(augmented;maxcolumn=length(main))
    compatibility = augmented[length(pivots)+1:end,length(main)+1:end-1]
    compatibility_rhs = augmented[length(pivots)+1:end,end]
    reference = [numeric[b][i,j] for (b,i,j) in system.coordinates]
    denominator = big(10)^decimal_digits
    rounded = [round(BigInt,x*denominator)//denominator for x in reference]
    s,small_pivots = affine_correct(compatibility,compatibility_rhs,rounded[small])
    recovered = copy(rounded)
    recovered[small] = s
    small_matrices = matrices_from_coordinates(system,recovered)
    for (b,block) in enumerate(system.blocks)
        if block.weight_kind != :main
            try
                exact_ldlt(small_matrices[b])
            catch err
                error("weighted block $b ($(block.label)): $(sprint(showerror,err))")
            end
        end
    end
    a,main_pivots = affine_correct(a0,target-as*s,rounded[main])
    recovered[main] = a
    recovered[small] == s || error("fixed weighted coordinates changed")
    h.matrix*recovered == target || error("homogeneous exact identity failed")
    matrices = matrices_from_coordinates(system,recovered)
    decompositions = map(eachindex(matrices)) do b
        try
            exact_ldlt(matrices[b])
        catch err
            error("recovered block $b ($(system.blocks[b].label)): $(sprint(showerror,err))")
        end
    end
    residual = system.target-lambda*system.distance-system.matrix[:,1:length(recovered)]*recovered
    qmatrix = system.matrix[:,length(recovered)+1:end]
    q,_ = affine_correct(qmatrix,residual,zeros(Q,size(qmatrix,2)))
    system.matrix*[recovered;q] == system.target-lambda*system.distance || error("affine exact identity failed")
    (matrices=matrices,decompositions=decompositions,multiplier=q,coordinates=recovered,
     lambda=lambda,small_pivots=small_pivots,main_pivots=main_pivots,
     main_rank=length(pivots),compatibility_rank=length(small_pivots))
end

end
