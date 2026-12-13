module LeanExport

using ..ExactPolynomial
using ..PaperProblem
using ..SymmetryReduction
using ..ExactRecovery
using ..IndependentVerification
using LinearAlgebra
using SHA, Serialization

export export_lean, split_averaging_proofs, slice_averaging_proofs

function lean_rational(q::Rational)
    n,d = numerator(q),denominator(q)
    d == 1 ? "($n : ℝ)" : "($n / $d : ℝ)"
end

function lean_monomial(e,names)
    terms = [e[i]==1 ? names[i] : "$(names[i])^$(e[i])" for i in eachindex(e) if e[i]>0]
    isempty(terms) ? "(1 : ℝ)" : join(terms," * ")
end

function lean_poly(p,names)
    isempty(p) && return "(0 : ℝ)"
    terms = String[]
    for e in sort(collect(keys(p));by=e -> (degree(e),e))
        push!(terms,"$(lean_rational(p[e])) * $(lean_monomial(e,names))")
    end
    sum_terms(terms)
end

function lean_data(p,names)
    isempty(p) && return "(0 : ℝ)"
    denominator_all = foldl(lcm,(denominator(c) for c in values(p));init=big(1))
    terms = String[]
    for e in sort(collect(keys(p));by=e -> (degree(e),e))
        coefficient = numerator(p[e])*(denominator_all÷denominator(p[e]))
        factors = join([",$(i-1):$(e[i])" for i in eachindex(e) if e[i]!=0])
        push!(terms,string(coefficient)*factors)
    end
    "polynomialData%["*join(names,", ")*"] \"$denominator_all|"*join(terms,";")*"\""
end

function sum_terms(xs)
    isempty(xs) && return "(0 : ℝ)"
    length(xs)<=16 && return "("*join(xs," + ")*")"
    middle = length(xs)÷2
    "("*sum_terms(xs[1:middle])*" + "*sum_terms(xs[middle+1:end])*")"
end
apply_args(f,args) = f*" "*join(("("*x*")" for x in args)," ")
gram_index(b) = b==1 ? 2 : b==2 ? 1 : b

function write_lean(path,contents)
    isfile(path) && read(path,String)==contents && return
    open(path,"w") do io
        write(io,contents)
    end
end

function split_averaging_proofs(root;first_stage=1)
    directory = joinpath(root,"Certificate")
    stages = sort([parse(Int,m[1]) for file in readdir(directory)
                   for m in (match(r"^Stage(\d+)\.lean$",file),) if m!==nothing])
    for s in stages
        s>=max(1,first_stage) || continue
        path = joinpath(directory,"Stage$s.lean")
        source = read(path,String)
        identity = findfirst("theorem stage$(s)_identity ",source)
        identity===nothing && continue
        nonnegative = findfirst("theorem stage$(s)_nonneg ",source)
        nonnegative===nothing && error("missing stage$(s)_nonneg")
        header = source[1:first(identity)-1]
        independent_header = replace(header,"import Certificate.Stage$(s-1)\n"=>
                                     "import Certificate.Stage$(s-1)Data\n")
        write_lean(joinpath(directory,"Stage$(s)Identity.lean"),
                   independent_header*source[first(identity):first(nonnegative)-1])
        wrapper_header = replace(header,"import Certificate.Stage$(s)Data\n"=>
                                 "import Certificate.Stage$(s)Identity\n")
        write_lean(path,wrapper_header*source[first(nonnegative):end])
    end
    path = joinpath(directory,"Identity.lean")
    source = read(path,String)
    identity = findfirst("theorem certificate_identity ",source)
    identity===nothing && return
    nonnegative = findfirst("theorem homogeneous_nonneg ",source)
    nonnegative===nothing && error("missing homogeneous_nonneg")
    header = source[1:first(identity)-1]
    s = maximum(stages)
    write_lean(joinpath(directory,"TargetIdentity.lean"),
               replace(header,"import Certificate.Stage$s\n"=>"import Certificate.Stage$(s)Data\n")*
               source[first(identity):first(nonnegative)-1])
    write_lean(path,"import Certificate.Stage$s\nimport Certificate.TargetIdentity\n"*
               source[first(nonnegative):end])
end

function export_target(root,problem,recovered,names,header)
    n = problem.n
    D = 2cld(n,2)
    denom = BigInt(denominator(recovered.lambda))
    lambda_numerator = numerator(recovered.lambda)
    gap_constant = coefficient(problem.gap,exponent_vector(n*n))
    c0 = numerator(denom*gap_constant+lambda_numerator)
    c1 = lambda_numerator*n^2
    c2 = denom*problem.gap_scale*big(n)^n
    sumx = sum_terms(names)
    sumsq = sum_terms(["$x^2" for x in names])
    args = join(names," ")
    binders = "("*args*" : ℝ)"
    target = "$c0 * $sumx^$D - $c1 * $sumx^$(D-2) * $sumsq - $c2 * $sumx^$(D-n) * (scalarPhi $args)"
    write_lean(joinpath(root,"Certificate","TargetData.lean"),
        "import InterfaceDefinitions\n"*header*"def homogeneous $binders : ℝ :=\n  $target\n")
end

function export_interface(root,problem,recovered,names,header)
    n = problem.n
    word = Dict(4=>"four",5=>"five",6=>"six")[n]
    value = "$(numerator(problem.uniform_gap)) / $(denominator(problem.uniform_gap))"
    kappa = recovered.lambda/problem.gap_scale
    coefficient = denominator(recovered.lambda)*problem.gap_scale
    lambda_numerator = numerator(recovered.lambda)
    function adapt(text)
        replace(text,
            "Matrix4"=>"Matrix$n", "Fin 4"=>"Fin $n", "K4"=>"K$n", "U4"=>"U$n",
            "DH4"=>"DH$n", "dimension_four"=>"dimension_$word",
            "61 / 32"=>value, "1 / 52"=>"$(numerator(kappa)) / $(denominator(kappa))",
            " / 4"=>" / $n", " = 4"=>" = $n", "≤ 4"=>"≤ $n",
            "416 * "=>"$coefficient * ", " - 8 * "=>" - $lambda_numerator * ",
            "linear_combination -4 * hs"=>"linear_combination $(lean_rational(-2lambda_numerator//n)) * hs")
    end
    args = join(names," ")
    binders = "("*join(names," ")*" : ℝ)"
    entries = ["A $i $j" for i in 0:n-1 for j in 0:n-1]
    matrixargs = join(("("*v*")" for v in entries)," ")
    rows = [sum_terms(entries[(i-1)*n+1:i*n]) for i in 1:n]
    cols = [sum_terms([entries[(i-1)*n+j] for i in 1:n]) for j in 1:n]
    scalar_rows = [sum_terms(names[(i-1)*n+1:i*n]) for i in 1:n]
    scalar_cols = [sum_terms([names[(i-1)*n+j] for i in 1:n]) for j in 1:n]
    per = sum_terms([join([names[(i-1)*n+p[i]] for i in 1:n]," * ") for p in PaperProblem.permutations(n)])
    scalar = join(scalar_rows," * ")*" + "*join(scalar_cols," * ")*" - $per"
    sumA = join(entries," + ")
    code = header*"abbrev Matrix4 := Fin 4 → Fin 4 → ℝ\n\n"*
        "def K4 : Set Matrix4 :=\n  { A | (∀ i j, 0 ≤ A i j) ∧\n"*
        join(["    "*join(entries[(i-1)*n+1:i*n]," + ")*(i==n ? " = 4 }" : " +") for i in 1:n],"\n")*
        "\n\ndef U4 : Matrix4 := fun _ _ => (1 / 4 : ℝ)\n\n"*
        "def scalarPermanent $binders : ℝ :=\n  $per\n\n"*
        "def scalarPhi $binders : ℝ :=\n  $(join(scalar_rows," * ")) + $(join(scalar_cols," * ")) - scalarPermanent $args\n\n"*
        "def φ (A : Matrix4) : ℝ := scalarPhi $matrixargs\n\n"*
        "def frobeniusSq (A : Matrix4) : ℝ :=\n  $(sum_terms(["($v)^2" for v in entries]))\n\n"*
        "notation:max \"‖\" A \"‖_F^2\" => frobeniusSq A\n"
    write_lean(joinpath(root,"InterfaceDefinitions.lean"),adapt(code))
    export_target(root,problem,recovered,names,header)
    finite_facts = join(["    have f$k (h : $k < $n) : (⟨$k, h⟩ : Fin $n) = $k := rfl\n" for k in 2:n-1])
    finite_simp = "    simp only ["*join(["f$k" for k in 2:n-1],", ")*"]\n"
    permanent_bridge = "import InterfaceDefinitions\nimport Mathlib.LinearAlgebra.Matrix.Permanent\n"*
        "import Mathlib.GroupTheory.Perm.Fin\nimport Mathlib.Tactic.NormNum\n"*
        "set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n"*
        "theorem explicit_permanent_bridge (A : Matrix$n) :\n"*
        "    scalarPermanent $matrixargs = Matrix.permanent A := by\n  classical\n"*
        "  simp (config := { maxSteps := 10000000 }) only [Matrix.permanent, Finset.univ_perm_fin_succ, Finset.sum_map,\n"*
        "    Fintype.sum_prod_type, Fin.sum_univ_succ, Fin.prod_univ_succ,\n"*
        "    Equiv.Perm.decomposeFin_symm_apply_zero,\n"*
        "    Equiv.Perm.decomposeFin_symm_apply_succ, Equiv.coe_toEmbedding]\n"*
        "  norm_num (config := { maxSteps := 10000000 }) [Equiv.Perm.decomposeFin, Equiv.permCongr_def,\n"*
        "    Equiv.Perm.decomposeOption, Equiv.swap_apply_def, scalarPermanent, Fin.succ, Fin.ext_iff]\n"*
        "  all_goals\n"*finite_facts*finite_simp*"    ring\n\n"*
        "theorem phi_matrix_bridge (A : Matrix$n) :\n"*
        "    φ A = (∏ i : Fin $n, ∑ j : Fin $n, A i j) +\n"*
        "      (∏ j : Fin $n, ∑ i : Fin $n, A i j) - Matrix.permanent A := by\n"*
        "  classical\n  rw [← explicit_permanent_bridge]\n"*
        "  simp only [φ, scalarPhi, Fin.sum_univ_succ, Fin.prod_univ_succ]\n"*
        "  norm_num [Fin.succ]\n  all_goals\n"*finite_facts*finite_simp*"    ring\n"
    write_lean(joinpath(root,"PermanentBridge.lean"),permanent_bridge)
    sumx = join(names," + ")
    normalized = ["($x / 4)" for x in names]
    dist = sum_terms(["($x - 1 / 4)^2" for x in names])
    code = "import InterfaceDefinitions\nimport Certificate.Identity\n"*
        "import Mathlib.Tactic.LinearCombination\nimport Mathlib.Tactic.Linarith\n"*
        "import Mathlib.Tactic.FinCases\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n"*
        "theorem scalarPhi_normalized $binders :\n"*
        "    scalarPhi $(join(normalized," ")) = scalarPhi $args / ($n : ℝ)^$n := by\n"*
        "  unfold scalarPhi scalarPermanent\n"*
        "  norm_num (config := { maxSteps := 10000000 }) only [div_mul_div_comm, ← add_div, ← sub_div]\n\n"*
        "theorem normalization $binders (hs : $sumx = 4) :\n    $(sum_terms(normalized)) = 1 := by\n  linarith\n\n"*
        "theorem homogenization $binders (hs : $sumx = 4) :\n    homogeneous $(join(normalized," ")) =\n    416 * ((61 / 32 : ℝ) - scalarPhi $args) - 8 * $dist := by\n"*
        "  have hn := normalization $args hs\n  unfold homogeneous\n  rw [hn, scalarPhi_normalized]\n  linear_combination -4 * hs\n\n"*
        "theorem distance_nonneg (A : Matrix4) : 0 ≤ ‖A - U4‖_F^2 := by\n"*
        "  unfold frobeniusSq\n  positivity\n\n"*
        "theorem distance_eq_zero (A : Matrix4) (h : ‖A - U4‖_F^2 = 0) : A = U4 := by\n"*
        "  simp only [frobeniusSq, Pi.sub_apply, U4] at h\n"
    function distance_zeros(indices,hyp)
        if length(indices)==1
            k = only(indices)
            return "  have ha$k : $(entries[k]) = (1 / 4 : ℝ) :=\n"*
                "    sub_eq_zero.mp (sq_eq_zero_iff.mp $hyp)\n"
        end
        middle = length(indices)<=16 ? length(indices)-1 : length(indices)÷2
        left,right = indices[1:middle],indices[middle+1:end]
        lhs = sum_terms(["($(entries[k]) - (1 / 4 : ℝ))^2" for k in left])
        rhs = sum_terms(["($(entries[k]) - (1 / 4 : ℝ))^2" for k in right])
        hl,hr = "hz$(first(left))_$(last(left))","hz$(first(right))_$(last(right))"
        "  rcases (add_eq_zero_iff_of_nonneg\n"*
            "    (show 0 ≤ $lhs by positivity)\n"*
            "    (show 0 ≤ $rhs by positivity)).mp $hyp with ⟨$hl, $hr⟩\n"*
            distance_zeros(left,hl)*distance_zeros(right,hr)
    end
    code *= distance_zeros(collect(eachindex(entries)),"h")
    code *= "  funext i j\n  fin_cases i <;> fin_cases j <;> simpa only [U4] using_assumption\n\n"*
        "theorem theorem_1_2_quantitative_stability_for_DH4\n"*
        "    (A : Matrix4) (hA : A ∈ K4) :\n"*
        "    (61 / 32 : ℝ) - φ A ≥ (1 / 52 : ℝ) * ‖A - U4‖_F^2 := by\n"*
        "  rcases hA with ⟨hp, hs⟩\n"
    nonnegargs = ["(div_nonneg (hp $i $j) (by norm_num : (0 : ℝ) ≤ 4))" for i in 0:n-1 for j in 0:n-1]
    code *= "  have hc := "*apply_args("homogeneous_nonneg",[["($v / 4)" for v in entries];nonnegargs])*"\n"*
        "  have hb := "*apply_args("homogenization",[entries;["hs"]])*"\n"*
        "  rw [hb] at hc\n  simp only [φ, frobeniusSq, Pi.sub_apply, U4]\n  linarith\n\n"*
        "theorem theorem_1_1_dittert_conjecture_dimension_four\n"*
        "    (A : Matrix4) (hA : A ∈ K4) :\n"*
        "    φ A ≤ 61 / 32 ∧ (φ A = 61 / 32 ↔ A = U4) := by\n"*
        "  have hs := theorem_1_2_quantitative_stability_for_DH4 A hA\n"*
        "  have hd := distance_nonneg A\n  constructor\n  · linarith\n"*
        "  · constructor\n    · intro heq\n      apply distance_eq_zero A\n      linarith\n"*
        "    · intro heq\n      subst A\n      norm_num [φ, scalarPhi, scalarPermanent, U4]\n"
    code = replace(code,"simpa only [U4] using_assumption"=>"simpa only [U4] using (by assumption)")
    marker = "theorem theorem_1_2_quantitative_stability_for_DH4"
    splitpoint = findfirst(marker,code)
    bridge = code[1:first(splitpoint)-1]
    bridge = replace(bridge,"import Certificate.Identity"=>"import Certificate.TargetData")
    write_lean(joinpath(root,"MatrixBridge.lean"),adapt(bridge))
    mainproof = "import MatrixBridge\nimport PermanentBridge\nimport Certificate.Identity\nset_option maxHeartbeats 0\n\n"*code[first(splitpoint):end]
    write_lean(joinpath(root,"Main.lean"),adapt(mainproof))
    audit = "import Main\nimport Lean.Util.CollectAxioms\n\nopen Lean in\nrun_cmd do\n"*
        "  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]\n"*
        "  for decl in #[``certificate_identity, ``phi_matrix_bridge, ``theorem_1_2_quantitative_stability_for_DH4,\n"*
        "      ``theorem_1_1_dittert_conjecture_dimension_four] do\n"*
        "    let axioms ← Lean.collectAxioms decl\n    for ax in axioms do\n"*
        "      unless allowed.contains ax do\n        throwError \"Unexpected axiom {ax} in {decl}\"\n"
    write_lean(joinpath(root,"Audit.lean"),adapt(audit))
end

function export_seed(root,problem,names,bases,weights,stage_parts,header,leanimports)
    N = length(names)
    args = join(names," ")
    binders = "("*args*" : ℝ)"
    seedterms = ["$(lean_data(weights[b],names)) * "*
                apply_args("gram$(gram_index(b))",[lean_data(v,names) for v in bases[b]]) for b in eachindex(bases)]
    imports = join(["import Certificate.Block$b" for b in eachindex(bases)],"\n")
    code = imports*"\nimport Certificate.Stage0Data\n"*replace(header,leanimports=>"")*
        "def seed $binders : ℝ :=\n  $(sum_terms(seedterms))\n\n"*
        "theorem stage0_identity $binders :\n    stage0 $args = seed $args := by\n"*
        "  dsimp only ["*join(["stage0";stage_parts;"seed";["gram$(gram_index(b))" for b in eachindex(bases)]],", ")*"]\n  ring\n\n"*
        "theorem stage0_nonneg $binders\n    "*
        join(["(h$i : 0 ≤ x$i)" for i in 0:N-1]," ")*" :\n    0 ≤ stage0 $args := by\n"*
        "  rw [stage0_identity]\n  unfold seed\n"
    for b in eachindex(bases)
        code *= "  have hb$b := "*apply_args("gram$(gram_index(b))_nonneg",[lean_data(v,names) for v in bases[b]])*"\n"
    end
    code *= "  positivity\n"
    write_lean(joinpath(root,"Certificate","Stage0.lean"),code)
end

function export_lean(directory,problem,system,recovered,verification;interface_only=false,seed_only=false)
    verification.verified || error("Lean export requires independent exact verification")
    n = problem.n
    d = cld(n,2)
    D = 2d
    N = n*n
    denom = BigInt(denominator(recovered.lambda))
    names = ["x$i" for i in 0:N-1]
    binders = "("*join(names," ")*" : ℝ)"
    args = join(names," ")
    root = joinpath(directory,"Lean")
    mkpath(joinpath(root,"Certificate"))
    leanimports = "import Mathlib.Data.Real.Basic\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.Positivity\n"
    header = leanimports*"noncomputable section\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n\n"
    write_lean(joinpath(root,"PolynomialData.lean"),read(joinpath(@__DIR__,"..","spec","PolynomialData.lean"),String))
    if interface_only
        export_interface(root,problem,recovered,names,header)
        return (root=root,)
    end
    cachedir = joinpath(directory,"lean_polynomial_cache")
    mkpath(cachedir)
    digest = open(sha256,joinpath(directory,"exact_certificate.jls"))
    function checkpoint(name,f)
        path = joinpath(cachedir,name*".jls")
        if isfile(path)
            data = deserialize(path)
            data.digest==digest && return data.polynomial
        end
        poly = f()
        serialize(path,(digest=digest,polynomial=poly))
        poly
    end
    weights = Poly[]
    bases = Vector{Poly}[]
    matrices = Matrix{Rational{BigInt}}[]
    decompositions = []
    seed = zero_poly()
    t = polynomial_sum((variable(N,i) for i in 1:N),N)
    for (b,block) in enumerate(system.blocks)
        gidx = gram_index(b)
        k = block.weight_kind==:main ? d : d-1
        g = degree(block.weight)
        basis = [scale(homogeneous_lift(centered_polynomial(block,v,n),n,k),big(n)^k//1)
                 for v in block.vectors]
        weight = scale(multiply(block.weight,power(t,D-g-2k)),big(n)^g//1)
        B = denom.*recovered.matrices[b]
        ldl = exact_ldlt(B)
        push!(bases,basis);push!(weights,weight);push!(matrices,B);push!(decompositions,ldl)
        zs = ["z$i" for i in 0:length(basis)-1]
        zbind = "("*join(zs," ")*" : ℝ)"
        gram = sum_terms(["$(lean_rational(B[i,j])) * $(zs[i]) * $(zs[j])"
                          for i in eachindex(zs) for j in eachindex(zs)])
        squares = sum_terms(["$(lean_rational(ldl.D[j])) * "*
            sum_terms(["$(lean_rational(ldl.L[i,j])) * $(zs[i])" for i in j:length(zs)])*"^2"
            for j in eachindex(zs)])
        code = header*"def gram$gidx $zbind : ℝ :=\n  $gram\n\n"*
            "def squares$gidx $zbind : ℝ :=\n  $squares\n\n"*
            "theorem gram$(gidx)_eq $zbind :\n    gram$gidx $(join(zs," ")) = squares$gidx $(join(zs," ")) := by\n  unfold gram$gidx squares$gidx\n  ring\n\n"*
            "theorem gram$(gidx)_nonneg $zbind :\n    0 ≤ gram$gidx $(join(zs," ")) := by\n  rw [gram$(gidx)_eq]\n  unfold squares$gidx\n  positivity\n"
        write_lean(joinpath(root,"Certificate","Block$b.lean"),code)
        println("Lean Gram block $b/$(length(system.blocks)) generated")
    end
    if seed_only
        groups,parts = String[],String[]
        for file in sort(readdir(joinpath(root,"Certificate");join=true))
            occursin(r"Stage0DataPiece\d+\.lean$",file) || continue
            for m in eachmatch(r"^def (stage0(?:Group|Part)\d+) "m,read(file,String))
                push!(startswith(m[1],"stage0Group") ? groups : parts,m[1])
            end
        end
        export_seed(root,problem,names,bases,weights,[groups;parts],header,leanimports)
        return (root=root,)
    end
    seed = checkpoint("stage0", () -> fast_homogeneous_lift(verification.seed,n,D;factor=denom*big(n)^D//1))
    target = copy(problem.gap)
    add!(target,problem.distance,-recovered.lambda)
    target = fast_homogeneous_lift(target,n,D;factor=denom*big(n)^D//1)

    stages = [seed]
    transformations = Vector{Vector{Vector{Int}}}()
    for axis in (:row,:column), k in 2:n
        maps = [PaperProblem.adjacent_transposition(n,j,k,axis) for j in 1:k]
        push!(transformations,maps)
        push!(stages,checkpoint("stage$(length(stages))", () ->
            IndependentVerification.coset_average(stages[end],n,axis,k)))
        println("Lean averaging data $(length(stages)-1) constructed")
    end
    tr = PaperProblem.adjacent_transposition(n,1,1,:transpose)
    push!(transformations,[collect(1:N),tr])
    final = copy(stages[end])
    add!(final,IndependentVerification.permute_polynomial(final,tr))
    push!(stages,scale(final,1//2))
    stages[end] == target || error("homogeneous certificate expansion does not match target")

    stage_parts = Vector{String}[]
    for (s,poly) in enumerate(stages)
        stage = s-1
        exponents = sort(collect(keys(poly));by=e -> (degree(e),e))
        definitions = String[]
        buffer = IOBuffer()
        imports = String[]
        groups = String[]
        group_parts = String[]
        chunk = 0
        function flush_piece!()
            isempty(group_parts) && return
            group = "stage$(stage)Group$chunk"
            push!(groups,group)
            write(buffer,"def $group $binders : ℝ :=\n  ",
                sum_terms(["$part $args" for part in group_parts]),"\n")
            module_name = "Certificate.Stage$(stage)DataPiece$chunk"
            push!(imports,"import $module_name")
            write_lean(joinpath(root,replace(module_name,'.'=>'/')*".lean"),
                "import PolynomialData\n"*header*String(take!(buffer)))
            empty!(group_parts)
            chunk += 1
        end
        for offset in 1:128:length(exponents)
            part = "stage$(stage)Part$(length(definitions))"
            push!(definitions,part)
            push!(group_parts,part)
            piece = Poly(e=>poly[e] for e in exponents[offset:min(offset+127,end)])
            write(buffer,"def $part $binders : ℝ :=\n  $(lean_data(piece,names))\n\n")
            length(group_parts)==16 && flush_piece!()
        end
        flush_piece!()
        code = join(imports,"\n")*"\n"*header*"def stage$stage $binders : ℝ :=\n  "*
            sum_terms(["$group $args" for group in groups])*"\n"
        push!(stage_parts,[groups;definitions])
        write_lean(joinpath(root,"Certificate","Stage$(stage)Data.lean"),code)
    end
    export_seed(root,problem,names,bases,weights,stage_parts[1],header,leanimports)

    for s in eachindex(transformations)
        maps = transformations[s]
        transformed = [[names[k] for k in image] for image in maps]
        average = "$(sum_terms([apply_args("stage$(s-1)",xs) for xs in transformed])) / $(length(maps))"
        code = "import Certificate.Stage$(s-1)\nimport Certificate.Stage$(s)Data\n"*
            replace(header,leanimports=>"")*
            "theorem stage$(s)_identity $binders :\n    stage$s $args = $average := by\n"*
            "  dsimp only ["*join([["stage$s","stage$(s-1)"];stage_parts[s];stage_parts[s+1]],", ")*"]\n  ring\n\n"*
            "theorem stage$(s)_nonneg $binders\n    "*
            join(["(h$i : 0 ≤ x$i)" for i in 0:N-1]," ")*" :\n    0 ≤ stage$s $args := by\n"*
            "  rw [stage$(s)_identity]\n"
        for (j,(xs,image)) in enumerate(zip(transformed,maps))
            code *= "  have ht$j := "*apply_args("stage$(s-1)_nonneg",[xs;["h$(i-1)" for i in image]])*"\n"
        end
        code *= "  positivity\n"
        write_lean(joinpath(root,"Certificate","Stage$s.lean"),code)
    end
    s = length(transformations)
    export_target(root,problem,recovered,names,header)
    code = "import Certificate.Stage$s\nimport Certificate.TargetData\n"*replace(header,leanimports=>"")*
        "theorem certificate_identity $binders :\n    homogeneous $args = stage$s $args := by\n"*
        "  dsimp only ["*join([["homogeneous","scalarPhi","scalarPermanent","stage$s"];stage_parts[end]],", ")*"]\n  ring\n\n"*
        "theorem homogeneous_nonneg $binders\n    "*
        join(["(h$i : 0 ≤ x$i)" for i in 0:N-1]," ")*" :\n    0 ≤ homogeneous $args := by\n"*
        "  rw [certificate_identity]\n  exact stage$(s)_nonneg $args $(join(["h$i" for i in 0:N-1]," "))\n"
    write_lean(joinpath(root,"Certificate","Identity.lean"),code)
    split_averaging_proofs(root)
    write_lean(joinpath(root,"lean-toolchain"),"leanprover/lean4:v4.30.0-rc1\n")
    write_lean(joinpath(root,"lakefile.toml"),
        "name = \"DittertPaperN$n\"\nversion = \"0.1.0\"\ndefaultTargets = [\"Dittert\"]\n\n"*
        "[[require]]\nname = \"mathlib\"\ngit = \"https://github.com/leanprover-community/mathlib4.git\"\n"*
        "rev = \"0c154d67103f74be3a0f2c509f72ccbf5be9f2a7\"\n\n"*
        "[[lean_lib]]\nname = \"Dittert\"\n"*
        "roots = [\"Main\", \"Audit\", \"InterfaceDefinitions\", \"MatrixBridge\", \"PermanentBridge\", \"PolynomialData\", \"Certificate\"]\n"*
        "globs = [\"Main\", \"Audit\"]\n")
    export_interface(root,problem,recovered,names,header)
    (root=root,stages=length(transformations),target=target)
end

include("LeanProofSlices.jl")

end
