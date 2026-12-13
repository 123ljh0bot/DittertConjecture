module RecoveryGauge

using LinearAlgebra
using Random
using ..ExactPolynomial
using ..SymmetryReduction
using ..ExactRecovery
using ..IndependentVerification

export fill_equality_gauges, compress_leading_face

function evaluation(p::Poly,x)
    value = big(0)//big(1)
    for (e,c) in p
        term = c
        for i in eachindex(e)
            e[i] == 0 || (term *= x[i]^e[i])
        end
        value += term
    end
    value
end

function sample_point(n,k)
    rng = MersenneTwister(176284+k)
    values = big.(rand(rng,-7:7,n*n-1))
    push!(values,n-sum(values))
    values
end

function exact_gauges(block,n)
    basis = [centered_polynomial(block,v,n) for v in block.vectors]
    m = length(basis)
    samples = [sample_point(n,k) for k in 1:max(2m,32)]
    a = Rational{BigInt}[evaluation(p,x) for x in samples,p in basis]
    reduced = copy(a)
    pivots = rref!(reduced)
    kernels = Vector{Rational{BigInt}}[]
    for j in setdiff(collect(1:m),pivots)
        v = zeros(Rational{BigInt},m)
        v[j] = 1
        for (r,pivot) in enumerate(pivots)
            v[pivot] = -reduced[r,j]
        end
        polynomial = zero_poly()
        for i in eachindex(basis)
            add!(polynomial,basis[i],v[i])
        end
        # Sampling only proposes relations; exact division certifies each one.
        divide_by_simplex(polynomial,n)
        push!(kernels,v)
    end
    kernels
end

function fill_equality_gauges(system,matrices,n;factor=0.01)
    result = Matrix{Float64}[]
    for (b,block) in enumerate(system.blocks)
        B = Matrix(matrices[b])
        gauges = exact_gauges(block,n)
        if !isempty(gauges)
            K = hcat(gauges...)
            F = Float64.(K)
            for j in 1:size(F,2)
                F[:,j] ./= norm(F[:,j])
            end
            B += factor*max(opnorm(B),1.0)*(F*F')
        end
        println("block $b gauges=$(length(gauges)) min_eigenvalue=$(minimum(eigvals(Symmetric(B))))")
        push!(result,B)
    end
    result
end

function compress_leading_face(system,n,d)
    degree_bound = 2d
    other_degree = max(n,maximum((degree(b.weight)+2(d-1) for b in system.blocks if b.weight_kind!=:main);init=0))
    other_degree >= degree_bound && return system
    transforms = Matrix{Rational{BigInt}}[]
    selected = Int[]
    for (b,block) in enumerate(system.blocks)
        m = length(block.vectors)
        if block.weight_kind!=:main
            push!(selected,b)
            push!(transforms,Matrix{Rational{BigInt}}(I,m,m))
            continue
        end
        basis = [centered_polynomial(block,v,n) for v in block.vectors]
        top = [Poly(e=>c for (e,c) in p if degree(e)==d) for p in basis]
        samples = [begin
            x = sample_point(n,k)
            x[end] -= n
            x
        end for k in 1:max(2m,32)]
        a = Rational{BigInt}[evaluation(p,x) for x in samples,p in top]
        pivots = rref!(a)
        kernels = Vector{Rational{BigInt}}[]
        for j in setdiff(collect(1:m),pivots)
            v = zeros(Rational{BigInt},m)
            v[j] = 1
            for (r,pivot) in enumerate(pivots)
                v[pivot] = -a[r,j]
            end
            polynomial = zero_poly()
            for i in eachindex(top)
                add!(polynomial,top[i],v[i])
            end
            divide_by_simplex(polynomial,n;simplex_sum=0)
            push!(kernels,v)
        end
        println("leading-degree face block $b: $m -> $(length(kernels))")
        if !isempty(kernels)
            push!(selected,b)
            push!(transforms,hcat(kernels...))
        end
    end
    transform_bases(select_blocks(system,selected),transforms)
end

end
