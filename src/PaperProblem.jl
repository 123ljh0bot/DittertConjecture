module PaperProblem

using ..ExactPolynomial

export build_problem, pairwise_preordering, symmetry_generators,
       permanent_polynomial

struct Problem
    n::Int
    x::Vector{Poly}
    rows::Vector{Poly}
    columns::Vector{Poly}
    permanent::Poly
    phi::Poly
    gap::Poly
    distance::Poly
    simplex_equality::Poly
    gap_scale::BigInt
    uniform_gap::Rational{BigInt}
end

function permutations(n::Int)
    out = Vector{Vector{Int}}()
    current = zeros(Int, n)
    used = falses(n)
    function visit(k::Int)
        if k > n
            push!(out, copy(current))
            return
        end
        for v in 1:n
            if !used[v]
                used[v] = true
                current[k] = v
                visit(k + 1)
                used[v] = false
            end
        end
    end
    visit(1)
    out
end

function permanent_polynomial(x::Vector{Poly}, n::Int)
    out = zero_poly()
    for p in permutations(n)
        term = constant(n*n, 1//1)
        for i in 1:n
            term = multiply(term, x[(i-1)*n + p[i]])
        end
        add!(out, term)
    end
    out
end

function build_problem(n::Integer)
    n >= 2 || throw(ArgumentError("dimension must be at least two"))
    n*n <= 64 || throw(ArgumentError("implementation supports at most 64 matrix variables"))
    n = Int(n)
    x = [variable(n*n, k) for k in 1:n*n]
    rows = [polynomial_sum((x[(i-1)*n+j] for j in 1:n), n*n) for i in 1:n]
    cols = [polynomial_sum((x[(i-1)*n+j] for i in 1:n), n*n) for j in 1:n]
    per = permanent_polynomial(x, n)
    phi = polynomial_sum((polynomial_product(rows, n*n),
                          polynomial_product(cols, n*n), scale(per, -1//1)), n*n)

    # Primitive integer scaling that reproduces Q4 = 61 - 32 phi exactly.
    scale_factor = BigInt(n)^n
    common = gcd(scale_factor, factorial(big(n)))
    gap_scale = scale_factor ÷ common
    uniform_gap = (2*scale_factor - factorial(big(n))) // scale_factor
    gap_constant = (2*scale_factor - factorial(big(n))) ÷ common
    gap = constant(n*n, gap_constant//1)
    add!(gap, phi, -gap_scale//1)

    distance = zero_poly()
    for xi in x
        centered = copy(xi)
        add!(centered, constant(n*n, 1//n), -1//1)
        add!(distance, multiply(centered, centered))
    end
    h = constant(n*n, n//1)
    for xi in x
        add!(h, xi, -1//1)
    end
    Problem(n, x, rows, cols, per, phi, gap, distance, h, gap_scale, uniform_gap)
end

function pairwise_preordering(p::Problem, d::Integer)
    2d >= degree(p.gap) || throw(ArgumentError("degree bound 2d is below the target degree"))
    nvars = p.n^2
    (
        main_basis = monomials_upto(nvars, d),
        single_weight_basis = monomials_upto(nvars, d-1),
        pair_weight_basis = monomials_upto(nvars, d-1),
        equality_multiplier_degree = 2d-1,
        single_weights = p.x,
        pair_weights = [(i,j,multiply(p.x[i],p.x[j])) for i in 1:nvars for j in i+1:nvars],
        equality = p.simplex_equality,
    )
end

function adjacent_transposition(n::Int, a::Int, b::Int, mode::Symbol)
    image = collect(1:n*n)
    index(i,j) = (i-1)*n+j
    for i in 1:n, j in 1:n
        ii, jj = i, j
        if mode == :transpose
            ii, jj = j, i
        else
            mode == :row && (ii = i == a ? b : i == b ? a : i)
            mode == :column && (jj = j == a ? b : j == b ? a : j)
        end
        image[index(i,j)] = index(ii,jj)
    end
    image
end

function symmetry_generators(n::Integer)
    n = Int(n)
    gens = Vector{Vector{Int}}()
    for i in 1:n-1
        push!(gens, adjacent_transposition(n, i, i+1, :row))
        push!(gens, adjacent_transposition(n, i, i+1, :column))
    end
    push!(gens, adjacent_transposition(n, 1, 1, :transpose))
    gens
end

end
