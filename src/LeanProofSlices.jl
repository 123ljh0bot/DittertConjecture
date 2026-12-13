# Invariant monomial orbits let each finite-average equality be checked in
# isolation; the assembly proof manipulates only already-certified sums.
function monomial_orbits(polynomials,n)
    generators = PaperProblem.symmetry_generators(n)
    remaining = Set(e for p in polynomials for e in keys(p))
    result = Vector{typeof(exponent_vector(n*n))}[]
    while !isempty(remaining)
        initial = minimum(remaining)
        orbit = Set([initial])
        queue = [initial]
        cursor = 1
        while cursor<=length(queue)
            e = queue[cursor]
            cursor += 1
            for image in generators
                transformed = zeros(Int,n*n)
                for i in eachindex(e)
                    transformed[image[i]] = e[i]
                end
                value = Tuple(transformed)
                if !(value in orbit)
                    push!(orbit,value)
                    push!(queue,value)
                end
            end
        end
        setdiff!(remaining,orbit)
        push!(result,sort!(collect(orbit)))
    end
    sort!(result;by=first)
end

function slice_averaging_proofs(directory,n;dry_run=false)
    root = joinpath(directory,"Lean")
    certdir = joinpath(root,"Certificate")
    digest = open(sha256,joinpath(directory,"exact_certificate.jls"))
    stages = Poly[]
    for s in 0:2(n-1)
        entry = deserialize(joinpath(directory,"lean_polynomial_cache","stage$s.jls"))
        entry.digest==digest || error("stale polynomial cache for stage $s")
        push!(stages,entry.polynomial)
    end
    transpose_map = PaperProblem.adjacent_transposition(n,1,1,:transpose)
    final = copy(stages[end])
    add!(final,IndependentVerification.permute_polynomial(final,transpose_map))
    push!(stages,scale(final,1//2))
    orbits = monomial_orbits(stages,n)
    orbit_index = Dict(e=>k for (k,orbit) in enumerate(orbits) for e in orbit)
    maps = Vector{Vector{Vector{Int}}}()
    for axis in (:row,:column),k in 2:n
        push!(maps,[PaperProblem.adjacent_transposition(n,j,k,axis) for j in 1:k])
    end
    push!(maps,[collect(1:n*n),transpose_map])
    restrictions = [[Poly(e=>p[e] for e in orbit if haskey(p,e)) for orbit in orbits] for p in stages]
    for (s,images) in enumerate(maps),k in eachindex(orbits)
        averaged = zero_poly()
        for image in images
            add!(averaged,IndependentVerification.permute_polynomial(restrictions[s][k],image),1//length(images))
        end
        averaged==restrictions[s+1][k] || error("slice $k does not reconstruct average $s")
    end
    dry_run && return (orbits=length(orbits),maximum_terms=maximum(length,orbits),stages=length(stages))

    protected = [joinpath(root,"Main.lean"),joinpath(root,"InterfaceDefinitions.lean"),
                 joinpath(certdir,"Block1.lean")]
    protected_hashes = [open(sha256,path) for path in protected]
    split_averaging_proofs(root)
    slice_dir = joinpath(certdir,"Slices")
    mkpath(slice_dir)
    names = ["x$i" for i in 0:n*n-1]
    args = join(names," ")
    binders = "($args : ℝ)"
    header = "noncomputable section\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n\n"
    calls(fs) = sum_terms(["$f $args" for f in fs])
    cells = Vector{Vector{Vector{String}}}()
    for (index,p) in enumerate(stages)
        s = index-1
        exponents = sort(collect(keys(p));by=e -> (degree(e),e))
        stage_cells = [String[] for _ in orbits]
        part_theorems,part_imports = String[],String[]
        part_count = cld(length(exponents),128)
        for (part_number,offset) in enumerate(1:128:length(exponents))
            part = "stage$(s)Part$(part_number-1)"
            group = (part_number-1)÷16
            source = read(joinpath(certdir,"Stage$(s)DataPiece$group.lean"),String)
            original = Poly(e=>p[e] for e in exponents[offset:min(offset+127,end)])
            occursin("def $part $binders : ℝ :=\n  $(lean_data(original,names))\n",source) ||
                error("stage $s data layout has changed at $part")
            pieces = Dict{Int,Poly}()
            for (e,c) in original
                k = orbit_index[e]
                get!(pieces,k,zero_poly())[e] = c
            end
            definitions = String[]
            part_cells = String[]
            for k in sort!(collect(keys(pieces)))
                cell = "stage$(s)Cell$(part_number-1)Orbit$k"
                push!(stage_cells[k],cell)
                push!(part_cells,cell)
                push!(definitions,"def $cell $binders : ℝ :=\n  $(lean_data(pieces[k],names))\n")
            end
            lemma = "$(part)_split"
            code = "import Certificate.Stage$(s)DataPiece$group\n"*header*
                join(definitions,"\n")*"\ntheorem $lemma $binders :\n"*
                "    $part $args = $(calls(part_cells)) := by\n"*
                "  dsimp only ["*join([part;part_cells],", ")*"]\n  ring\n"
            write_lean(joinpath(slice_dir,"Stage$(s)Part$(part_number-1).lean"),code)
            push!(part_theorems,lemma)
            push!(part_imports,"import Certificate.Slices.Stage$(s)Part$(part_number-1)")
        end
        orbit_names = ["stage$(s)Orbit$k" for k in eachindex(orbits)]
        code = "import Certificate.Stage$(s)Data\n"*join(part_imports,"\n")*"\n"*header
        for (k,orbit_name) in enumerate(orbit_names)
            code *= "def $orbit_name $binders : ℝ :=\n  $(calls(stage_cells[k]))\n\n"
        end
        group_names = ["stage$(s)Group$g" for g in 0:cld(part_count,16)-1]
        code *= "theorem stage$(s)_sliced $binders :\n"*
            "    stage$s $args = $(calls(orbit_names)) := by\n"*
            "  dsimp only ["*join(["stage$s";group_names;orbit_names],", ")*"]\n"*
            "  rw ["*join(part_theorems,", ")*"]\n  ring\n"
        write_lean(joinpath(slice_dir,"Stage$(s)View.lean"),code)
        push!(cells,stage_cells)
    end
    for (s,images) in enumerate(maps)
        previous = s-1
        imports = String[]
        for k in eachindex(orbits)
            current_name = "stage$(s)Orbit$k"
            previous_name = "stage$(previous)Orbit$k"
            average = sum_terms([apply_args(previous_name,[names[i] for i in image]) for image in images])*" / $(length(images))"
            code = "import Certificate.Slices.Stage$(previous)View\n"*
                "import Certificate.Slices.Stage$(s)View\n"*header*
                "theorem stage$(s)_orbit$(k)_identity $binders :\n"*
                "    $current_name $args = $average := by\n"*
                "  dsimp only ["*join([current_name;previous_name;cells[s][k];cells[s+1][k]],", ")*"]\n  ring\n"
            module_name = "Certificate.Slices.Stage$(s)Orbit$k"
            write_lean(joinpath(root,replace(module_name,'.'=>'/')*".lean"),code)
            push!(imports,"import $module_name")
        end
        path = joinpath(certdir,"Stage$(s)Identity.lean")
        original = read(path,String)
        marker = findfirst("theorem stage$(s)_identity ",original)
        marker===nothing && error("missing averaging statement $s")
        proof = findnext(" := by",original,first(marker))
        proof===nothing && error("missing averaging proof $s")
        statement = original[first(marker):first(proof)-1]
        rewrites = [["stage$(s)_sliced","stage$(previous)_sliced"];
                    ["stage$(s)_orbit$(k)_identity" for k in eachindex(orbits)]]
        code = join(imports,"\n")*"\n"*header*statement*" := by\n"*
            "  simp only ["*join(rewrites,", ")*"]\n  ring\n"
        write_lean(path,code)
    end
    [open(sha256,path) for path in protected]==protected_hashes || error("paper interface changed during slicing")
    (orbits=length(orbits),maximum_terms=maximum(length,orbits),stages=length(stages))
end
