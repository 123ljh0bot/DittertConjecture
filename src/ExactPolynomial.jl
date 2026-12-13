module ExactPolynomial

export Poly, zero_poly, constant, variable, monomial, add!, scale, multiply,
       power, polynomial_sum, polynomial_product, coefficient, degree,
       monomials_upto, exponent_vector, homogeneous_lift

const Exp = Tuple{Vararg{Int}}
const Poly = Dict{Exp,Rational{BigInt}}

exponent_vector(n::Integer) = ntuple(_ -> 0, n)
zero_poly() = Poly()

function rationalize_big(q::Rational)
    BigInt(numerator(q)) // BigInt(denominator(q))
end

function constant(nvars::Integer, q::Rational)
    p = zero_poly()
    c = rationalize_big(q)
    iszero(c) || (p[exponent_vector(nvars)] = c)
    p
end

function variable(nvars::Integer, i::Integer)
    1 <= i <= nvars || throw(BoundsError(1:nvars, i))
    e = collect(exponent_vector(nvars))
    e[i] = 1
    monomial(Tuple(e), 1//1)
end

function monomial(e::Exp, q::Rational)
    any(x -> x < 0, e) && throw(ArgumentError("negative monomial exponent"))
    p = zero_poly()
    c = rationalize_big(q)
    iszero(c) || (p[e] = c)
    p
end

degree(e::Exp) = sum(e)
degree(p::Poly) = isempty(p) ? -1 : maximum(degree(e) for e in keys(p))

function add!(p::Poly, q::Poly, scale::Rational=1//1)
    c = rationalize_big(scale)
    for (e, a) in q
        b = get(p, e, 0//1) + c*a
        iszero(b) ? delete!(p, e) : (p[e] = b)
    end
    p
end

function scale(p::Poly, q::Rational)
    c = rationalize_big(q)
    iszero(c) && return zero_poly()
    Poly(e => c*a for (e, a) in p)
end

function multiply(p::Poly, q::Poly)
    (isempty(p) || isempty(q)) && return zero_poly()
    out = zero_poly()
    for (a, ca) in p, (b, cb) in q
        length(a) == length(b) || throw(DimensionMismatch("polynomial variable counts differ"))
        e = ntuple(i -> a[i] + b[i], length(a))
        out[e] = get(out, e, 0//1) + ca*cb
    end
    filter!(kv -> !iszero(last(kv)), out)
    out
end

function power(p::Poly, k::Integer)
    k >= 0 || throw(ArgumentError("negative polynomial power"))
    nvars = isempty(p) ? 0 : length(first(keys(p)))
    result, base, e = constant(nvars, 1//1), p, k
    while e > 0
        isodd(e) && (result = multiply(result, base))
        e >>= 1
        e > 0 && (base = multiply(base, base))
    end
    result
end

function polynomial_sum(ps, nvars::Integer)
    out = zero_poly()
    for p in ps
        add!(out, p)
    end
    isempty(out) && return out
    length(first(keys(out))) == nvars || throw(DimensionMismatch("unexpected variable count"))
    out
end

function polynomial_product(ps, nvars::Integer)
    out = constant(nvars, 1//1)
    for p in ps
        out = multiply(out, p)
    end
    out
end

coefficient(p::Poly, e::Exp) = get(p, e, 0//1)

function homogeneous_lift(p::Poly,n::Int,d::Int)
    t = scale(polynomial_sum((variable(n*n,i) for i in 1:n*n),n*n),1//n)
    out = zero_poly()
    for (e,a) in p
        degree(e) <= d || error("homogenization degree is below polynomial degree")
        add!(out,multiply(monomial(e,a),power(t,d-degree(e))))
    end
    out
end

function monomials_upto(nvars::Integer, maxdegree::Integer)
    nvars >= 0 && maxdegree >= 0 || throw(ArgumentError("negative dimension or degree"))
    result = Exp[]
    current = zeros(Int, nvars)
    function visit(i::Int, remaining::Int)
        if i > nvars
            remaining == 0 && push!(result, Tuple(current))
            return
        end
        for k in 0:remaining
            current[i] = k
            visit(i + 1, remaining - k)
        end
        current[i] = 0
    end
    for d in 0:maxdegree
        visit(1, d)
    end
    result
end

end
