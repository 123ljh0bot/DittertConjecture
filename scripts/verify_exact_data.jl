using DittertPaperReproduction
using DittertPaperReproduction.CertificateIO
using DittertPaperReproduction.PaperProblem
using DittertPaperReproduction.IndependentVerification

data = read_exact_data(only(ARGS))
result = independently_verify(build_problem(data.dimension),data.system,data.recovered)
@assert result.verified
println("portable exact certificate independently verified")
