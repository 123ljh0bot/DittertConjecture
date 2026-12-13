module InvariantCoefficients

using ..ExactPolynomial
using ..PaperProblem
using ..SymmetryReduction

export Canonicalizer, canonical, orbit_coefficients, multiply_invariant,
       build_coefficient_system, CoefficientSystem, invariant_monomials

const OrbitPoly = Dict{Tuple{Vararg{Int}},Rational{BigInt}}
const PERMUTATION_CACHE = Dict{Int,Vector{Vector{Int}}}()

mutable struct Canonicalizer
    n::Int
    cache::Dict{Tuple{Vararg{Int}},Tuple{Vararg{Int}}}
end
Canonicalizer(n::Int) = Canonicalizer(n,Dict())

function canonical_uncached(e, n)
    degree(e) == 0 && return Tuple(e)
    a = reshape(collect(e),n,n)'
    function orientation(a)
        rows = [i for i in 1:n if any(!iszero,a[i,:])]
        cols = [j for j in 1:n if any(!iszero,a[:,j])]
        coldegrees = vec(sum(a;dims=1))
        signatures = Dict(i => (sum(a[i,:]),Tuple(sort([(coldegrees[j],a[i,j]) for j in cols if a[i,j]>0])))
                          for i in rows)
        groups = [[i for i in rows if signatures[i]==signature] for signature in sort(unique(collect(values(signatures))))]
        orders = [Int[]]
        for group in groups
            permutations = get!(PERMUTATION_CACHE,length(group)) do
                PaperProblem.permutations(length(group))
            end
            orders = [[prefix;group[p]] for prefix in orders for p in permutations]
        end
        best = nothing
        for r in orders
            column_vectors = sort([Tuple(a[r,j]) for j in cols])
        v = zeros(Int,n,n)
            for (j,c) in enumerate(column_vectors), i in eachindex(r)
                v[i,j] = c[i]
            end
            candidate = Tuple(vec(v'))
            (best === nothing || candidate < best) && (best = candidate)
        end
        best
    end
    min(orientation(a),orientation(a'))
end

packing_type(nvars) = 3nvars <= 128 ? UInt128 : BigInt
packing_bits(::Type{UInt128}) = 3
packing_bits(::Type{BigInt}) = 4

function pack(e,::Type{T}=packing_type(length(e))) where {T<:Integer}
    bits = packing_bits(T)
    all(k -> 0 <= k < (1 << bits),e) || error("exponent exceeds packed field width")
    T==UInt128 && bits*length(e)>128 && error("exponent vector exceeds packed integer width")
    foldl((x,i) -> x | (T(e[i]) << (bits*(i-1))),eachindex(e);init=zero(T))
end

function unpack(e::T,nvars) where {T<:Integer}
    bits = packing_bits(T)
    mask = (one(T)<<bits)-one(T)
    ntuple(i -> Int((e >> (bits*(i-1))) & mask),nvars)
end

function integral_terms(p::Poly)
    den = foldl(lcm,(denominator(a) for a in values(p));init=big(1))
    terms = [(pack(e),Int128(numerator(a)*(den÷denominator(a)))) for (e,a) in p]
    terms,den
end

function gram_orbit_column(left,right,weight,c,cache::Dict{T,T}) where {T<:Integer}
    a,ad = left
    b,bd = right
    w,wd = weight
    bound = sum(abs(big(x)) for (_,x) in a)*sum(abs(big(x)) for (_,x) in b)*sum(abs(big(x)) for (_,x) in w)
    bound <= typemax(Int128) || error("packed coefficient arithmetic bound exceeded")
    raw = Dict{T,Int128}()
    for (ea,ca) in a,(eb,cb) in b,(ew,cw) in w
        key = ea+eb+ew
        raw[key] = get(raw,key,Int128(0))+ca*cb*cw
    end
    grouped = Dict{T,Int128}()
    nvars = c.n^2
    for (key,value) in raw
        iszero(value) && continue
        orbit = packed_canonical!(cache,c,key)
        grouped[orbit] = get(grouped,orbit,Int128(0))+value
    end
    den = ad*bd*wd
    OrbitPoly(unpack(key,nvars) => big(value)//den for (key,value) in grouped if !iszero(value))
end

const PACKED_ACTIONS = Dict{Int,Vector{Vector{Tuple{Int,UInt128}}}}()
const WIDE_PACKED_ACTIONS = Dict{Int,Vector{Vector{Tuple{Int,BigInt}}}}()

function packed_actions(n,::Type{T}=packing_type(n*n)) where {T<:Integer}
    store = T==UInt128 ? PACKED_ACTIONS : WIDE_PACKED_ACTIONS
    bits = packing_bits(T)
    field = (one(T)<<bits)-one(T)
    get!(store,n) do
        result = Vector{Tuple{Int,T}}[]
        for map in symmetry_generators(n)
            shifts = Dict{Int,T}()
            for i in eachindex(map)
                shift = bits*(map[i]-i)
                shifts[shift] = get(shifts,shift,zero(T)) | (field << (bits*(i-1)))
            end
            push!(result,[(shift,mask) for (shift,mask) in shifts])
        end
        result
    end
end

function packed_transform(key::T,action) where {T<:Integer}
    result = zero(T)
    for (shift,mask) in action
        result |= shift>=0 ? (key&mask)<<shift : (key&mask)>>(-shift)
    end
    result
end

function packed_canonical!(cache::Dict{T,T},c,key::T) where {T<:Integer}
    haskey(cache,key) && return cache[key]
    representative = pack(canonical(c,unpack(key,c.n^2)),T)
    orbit = [key]
    cache[key] = representative
    for point in orbit,action in packed_actions(c.n,T)
        other = packed_transform(point,action)
        if !haskey(cache,other)
            cache[other] = representative
            push!(orbit,other)
        end
    end
    representative
end

function canonical(c::Canonicalizer, e)
    get!(c.cache,e) do
        canonical_uncached(e,c.n)
    end
end

function orbit_coefficients(p::Poly, c::Canonicalizer;cache=nothing)
    out = OrbitPoly()
    for (e,a) in p
        k = cache===nothing ? canonical(c,e) : unpack(packed_canonical!(cache,c,pack(e)),c.n^2)
        out[k] = get(out,k,0//1)+a
    end
    filter!(kv -> !iszero(last(kv)),out)
    out
end

function multiply_invariant(p::OrbitPoly, q::Poly, c::Canonicalizer)
    out = OrbitPoly()
    for (e,a) in p, (f,b) in q
        k = canonical(c,ntuple(i -> e[i]+f[i],length(e)))
        out[k] = get(out,k,0//1)+a*b
    end
    filter!(kv -> !iszero(last(kv)),out)
    out
end

function invariant_monomials(n::Int, d::Int, c::Canonicalizer)
    levels = [Set([exponent_vector(n*n)])]
    for k in 1:d
        next = Set{Tuple{Vararg{Int}}}()
        for e in levels[end], i in eachindex(e)
            v = collect(e)
            v[i] += 1
            push!(next,canonical(c,Tuple(v)))
        end
        push!(levels,next)
    end
    sort!(collect(union(levels...));by=e -> (degree(e),e))
end

struct CoefficientSystem
    blocks::Vector{Block}
    coordinates::Vector{Tuple{Int,Int,Int}}
    multiplier_basis::Vector{Tuple{Vararg{Int}}}
    rows::Vector{Tuple{Vararg{Int}}}
    matrix::Matrix{Rational{BigInt}}
    target::Vector{Rational{BigInt}}
    distance::Vector{Rational{BigInt}}
end

function build_coefficient_system(problem,blocks,d;progress=println)
    T = packing_type(problem.n^2)
    2d < (1 << packing_bits(T)) || error("degree exceeds packed coefficient field width")
    c = Canonicalizer(problem.n)
    cache = Dict{T,T}()
    cols = OrbitPoly[]
    coords = Tuple{Int,Int,Int}[]
    for (b,block) in enumerate(blocks)
        basis = [centered_polynomial(block,v,problem.n) for v in block.vectors]
        integral = integral_terms.(basis)
        weight = integral_terms(block.weight)
        for i in eachindex(basis), j in i:length(basis)
            column = gram_orbit_column(integral[i],integral[j],weight,c,cache)
            i != j && (column = OrbitPoly(e=>2a for (e,a) in column))
            push!(cols,column)
            push!(coords,(b,i,j))
        end
        progress("coefficient block $b/$(length(blocks))")
    end
    multiplier = invariant_monomials(problem.n,2d-1,c)
    for e in multiplier
        push!(cols,orbit_coefficients(multiply(problem.simplex_equality,monomial(e,1//1)),c;cache))
    end
    target = orbit_coefficients(problem.gap,c;cache)
    distance = orbit_coefficients(problem.distance,c;cache)
    rows = sort!(collect(union(keys(target),keys(distance),(keys(p) for p in cols)...));by=e -> (degree(e),e))
    matrix = [get(col,e,0//1) for e in rows,col in cols]
    CoefficientSystem(blocks,coords,multiplier,rows,matrix,
        [get(target,e,0//1) for e in rows],[get(distance,e,0//1) for e in rows])
end

end
