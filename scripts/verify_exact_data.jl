using DittertPaperReproduction
using DittertPaperReproduction.CertificateIO
using DittertPaperReproduction.ExactPolynomial: constant, multiply
using DittertPaperReproduction.PaperProblem
using DittertPaperReproduction.IndependentVerification

data = read_exact_data(only(ARGS))
n = data.dimension
n in 4:6 || error("This verifier supports dimensions 4, 5 and 6")
data.recovered.lambda > 0 || error("The stability parameter must be positive")
isempty(data.system.blocks) && error("The certificate must contain a Gram block")

problem = build_problem(n)
nvars = n^2
d = cld(n, 2)
allowed_weights = Dict(
    :main => constant(nvars, 1//1),
    :single => problem.x[1],
    :same => multiply(problem.x[1], problem.x[2]),
    :disjoint => multiply(problem.x[1], problem.x[n+2]),
)

for (i, block) in enumerate(data.system.blocks)
    expected_weight = get(allowed_weights, block.weight_kind, nothing)
    block.weight == expected_weight || error("Invalid SOS weight in block $i")

    degree_bound = block.weight_kind == :main ? d : d - 1
    for exponents in block.monomials
        length(exponents) == nvars &&
            all(e -> 0 <= e <= degree_bound, exponents) &&
            sum(exponents) <= degree_bound || error("Invalid monomial in block $i")
    end

    k = length(block.vectors)
    k > 0 && size(data.recovered.matrices[i]) == (k, k) ||
        error("Invalid Gram matrix size in block $i")
    for vector in block.vectors
        all(j -> 1 <= j <= length(block.monomials), keys(vector)) ||
            error("Invalid basis index in block $i")
    end
end

result = independently_verify(problem, data.system, data.recovered)
@assert result.verified
println("portable exact certificate independently verified")
