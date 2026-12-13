module SymmetryReduction

using ..ExactPolynomial
using ..PaperProblem

export reduced_blocks, Block, centered_polynomial, partitions, irrep_dimension

const SparseVector = Dict{Int,BigInt}

struct Block
    label::String
    weight_kind::Symbol
    weight::Poly
    vectors::Vector{Dict{Int,Rational{BigInt}}}
    monomials::Vector{Tuple{Vararg{Int}}}
end

function partitions(n::Int, cap::Int=n)
    n == 0 && return [Int[]]
    out = Vector{Int}[]
    for k in min(n,cap):-1:1, rest in partitions(n-k,k)
        push!(out, [k; rest])
    end
    out
end

function irrep_dimension(shape)
    n = sum(shape)
    hooks = big(1)
    for i in eachindex(shape), j in 1:shape[i]
        hooks *= shape[i]-j + count(k -> shape[k] >= j, i+1:length(shape)) + 1
    end
    Int(factorial(big(n)) ÷ hooks)
end

function all_permutations(xs::Vector{Int})
    isempty(xs) && return [Int[]]
    out = Vector{Int}[]
    for (i,x) in enumerate(xs), rest in all_permutations([xs[1:i-1];xs[i+1:end]])
        push!(out,[x;rest])
    end
    out
end

function variable_image(n, labels, perm, axis)
    map = collect(1:n)
    for (i,v) in enumerate(labels)
        map[v] = perm[i]
    end
    [axis == :row ? (map[i]-1)*n+j : (i-1)*n+map[j] for i in 1:n for j in 1:n]
end

function exponent_image(e, map)
    out = zeros(Int,length(e))
    for i in eachindex(e)
        out[map[i]] = e[i]
    end
    Tuple(out)
end

function add_vector!(dest::SparseVector, src::SparseVector, c::Integer=1)
    for (i,a) in src
        b = get(dest,i,big(0)) + c*a
        iszero(b) ? delete!(dest,i) : (dest[i] = b)
    end
    dest
end

function primitive!(v::SparseVector)
    isempty(v) && return v
    g = foldl(gcd, values(v); init=big(0))
    firstval = v[minimum(keys(v))]
    firstval < 0 && (g = -g)
    if g != 1
        for i in keys(v)
            v[i] = v[i] ÷ g
        end
    end
    v
end

mutable struct Context
    n::Int
    monomials::Vector{Tuple{Vararg{Int}}}
    index::Dict{Tuple{Vararg{Int}},Int}
    actions::Dict{Tuple{Vararg{Int}},Vector{Int}}
end

function action(ctx::Context, map)
    get!(ctx.actions,Tuple(map)) do
        [ctx.index[exponent_image(e,map)] for e in ctx.monomials]
    end
end

function transform(v::SparseVector, image)
    SparseVector(image[i] => a for (i,a) in v)
end

function symmetrize(ctx, v, labels, axis, alternating)
    length(labels) <= 1 && return v
    result = SparseVector()
    for perm in all_permutations(labels)
        inversions = sum(perm[i] > perm[j] for i in eachindex(perm) for j in i+1:length(perm))
        sign = alternating && isodd(inversions) ? -1 : 1
        add_vector!(result, transform(v, action(ctx,variable_image(ctx.n,labels,perm,axis))),sign)
    end
    primitive!(result)
end

function young_project(ctx, v, labels, shape, axis)
    rows = Vector{Int}[]
    offset = 0
    for width in shape
        push!(rows,labels[offset+1:offset+width])
        offset += width
    end
    for row in rows
        v = symmetrize(ctx,v,row,axis,false)
        isempty(v) && return v
    end
    for j in 1:maximum(shape; init=0)
        col = [row[j] for row in rows if length(row) >= j]
        v = symmetrize(ctx,v,col,axis,true)
        isempty(v) && return v
    end
    v
end

function involution_project(ctx,v,map,sign)
    out = copy(v)
    add_vector!(out,transform(v,action(ctx,map)),sign)
    primitive!(out)
end

function independent_image(ctx, factors; transpose_sign=0, diagonal_sign=0)
    pivots = Dict{Int,SparseVector}()
    n = ctx.n
    transpose_map = [(j-1)*n+i for i in 1:n for j in 1:n]
    diag_map = variable_image(n,[1,2],[2,1],:row)
    col_map = variable_image(n,[1,2],[2,1],:column)
    diag_map = [col_map[k] for k in diag_map]
    row_actions = Vector{Int}[]
    for (labels,shape,axis) in factors
        offset = 0
        for width in shape
            row = labels[offset+1:offset+width]
            for j in 1:length(row)-1
                image = variable_image(n,row[j:j+1],reverse(row[j:j+1]),axis)
                push!(row_actions,action(ctx,image))
            end
            offset += width
        end
    end
    visited = falses(length(ctx.monomials))
    for k in eachindex(ctx.monomials)
        visited[k] && continue
        orbit = [k]
        visited[k] = true
        for index in orbit, map in row_actions
            other = map[index]
            if !visited[other]
                visited[other] = true
                push!(orbit,other)
            end
        end
        v = SparseVector(k=>big(1))
        for (labels,shape,axis) in factors
            v = young_project(ctx,v,labels,shape,axis)
            isempty(v) && break
        end
        isempty(v) && continue
        diagonal_sign != 0 && (v = involution_project(ctx,v,diag_map,diagonal_sign))
        transpose_sign != 0 && (v = involution_project(ctx,v,transpose_map,transpose_sign))
        while !isempty(v)
            p = minimum(keys(v))
            if !haskey(pivots,p)
                pivots[p] = primitive!(v)
                break
            end
            w = pivots[p]
            a,b = v[p],w[p]
            for i in keys(v)
                v[i] *= b
            end
            add_vector!(v,w,-a)
            primitive!(v)
        end
    end
    [pivots[i] for i in sort(collect(keys(pivots)))]
end

function centered_polynomial(block::Block, v::AbstractDict, n::Int)
    out = zero_poly()
    center = big(0)//big(1)
    for (i,c) in v
        e = block.monomials[i]
        add!(out,monomial(e,c//1))
        center += c//(big(n)^degree(e))
    end
    add!(out,constant(n*n,center),-1//1)
    out
end

function make_context(n,d)
    basis = filter(e -> degree(e)>0,monomials_upto(n*n,d))
    Context(n,basis,Dict(e=>i for (i,e) in enumerate(basis)),Dict())
end

function reduced_blocks(n::Int,d::Int; progress=println)
    result = Block[]
    function append_block(ctx,kind,label,factors;ts=0,ds=0)
        vectors = independent_image(ctx,factors;transpose_sign=ts,diagonal_sign=ds)
        isempty(vectors) && return
        weight = kind == :main ? constant(n*n,1//1) :
                 kind == :single ? variable(n*n,1) :
                 kind == :same ? multiply(variable(n*n,1),variable(n*n,2)) :
                 multiply(variable(n*n,1),variable(n*n,n+2))
        push!(result,Block(label,kind,weight,vectors,ctx.monomials))
        progress("block $label: $(length(vectors))")
    end
    for (kind,k,labels) in ((:main,d,collect(1:n)),(:single,d-1,collect(2:n)),
                               (:disjoint,d-1,collect(3:n)))
        ctx = make_context(n,k)
        shapes = partitions(length(labels))
        for i in eachindex(shapes), j in i:length(shapes)
            a,b = shapes[i],shapes[j]
            factors = [(labels,a,:row),(labels,b,:column)]
            for ts in (i == j ? (-1,1) : (0,)), ds in (kind == :disjoint ? (-1,1) : (0,))
                label = "$(kind)_$(join(a,'-'))_$(join(b,'-'))_t$(ts)_d$(ds)"
                append_block(ctx,kind,label,factors;ts,ds)
            end
        end
    end
    ctx = make_context(n,d-1)
    for a in partitions(n-1), b in partitions(2), c in partitions(n-2)
        factors = [(collect(2:n),a,:row),(collect(1:2),b,:column),(collect(3:n),c,:column)]
        label = "same_$(join(a,'-'))_$(join(b,'-'))_$(join(c,'-'))"
        append_block(ctx,:same,label,factors)
    end
    result
end

end
