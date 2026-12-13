module CertificateIO

using TOML
using ..ExactPolynomial
using ..SymmetryReduction
using ..ExactRecovery

export write_exact_data, read_exact_data

encode(q::Rational) = string(numerator(q))*"/"*string(denominator(q))
function decode(text)
    parts = split(text,'/')
    parse(BigInt,parts[1])//parse(BigInt,parts[2])
end

function write_exact_data(path,n,system,recovered)
    blocks = Dict{String,Any}[]
    for (b,block) in enumerate(system.blocks)
        matrix = recovered.matrices[b]
        push!(blocks,Dict(
            "label"=>block.label,"weight_kind"=>string(block.weight_kind),
            "weight"=>[Dict("exponents"=>collect(e),"coefficient"=>encode(c)) for (e,c) in sort(collect(block.weight);by=first)],
            "basis_monomials"=>collect.(block.monomials),
            "basis_vectors"=>[[Dict("index"=>i,"coefficient"=>encode(c)) for (i,c) in sort(collect(v);by=first)] for v in block.vectors],
            "matrix"=>[[encode(matrix[i,j]) for j in axes(matrix,2)] for i in axes(matrix,1)],
        ))
    end
    open(path,"w") do io
        TOML.print(io,Dict("format"=>"dittert-exact-certificate-v1","dimension"=>n,
            "lambda"=>encode(recovered.lambda),"blocks"=>blocks))
    end
end

function read_exact_data(path)
    data = TOML.parsefile(path)
    data["format"]=="dittert-exact-certificate-v1" || error("unknown exact certificate format")
    blocks = Block[]
    matrices = Matrix{Rational{BigInt}}[]
    for entry in data["blocks"]
        weight = Poly(Tuple(term["exponents"])=>decode(term["coefficient"]) for term in entry["weight"])
        monomials = Tuple{Vararg{Int}}[Tuple(e) for e in entry["basis_monomials"]]
        vectors = [Dict(Int(term["index"])=>decode(term["coefficient"]) for term in v) for v in entry["basis_vectors"]]
        push!(blocks,Block(entry["label"],Symbol(entry["weight_kind"]),weight,vectors,monomials))
        rows = entry["matrix"]
        push!(matrices,[decode(rows[i][j]) for i in eachindex(rows),j in eachindex(rows)])
    end
    (dimension=data["dimension"],system=(blocks=blocks,),
        recovered=(lambda=decode(data["lambda"]),matrices=matrices,decompositions=exact_ldlt.(matrices)))
end

end
