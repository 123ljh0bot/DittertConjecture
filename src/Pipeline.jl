module Pipeline

using Dates, TOML, Serialization, LinearAlgebra
using ..PaperProblem
using ..SymmetryReduction
using ..InvariantCoefficients
using ..NumericalSOS
using ..ExactRecovery
using ..RecoveryGauge
using ..IndependentVerification
using ..LeanExport
using ..CertificateIO
using ..RunLog
using ..ExactPolynomial: degree

export reproduce

function reset_log!(n)
    empty!(run_record)
    merge!(run_record,Dict("dimension"=>n,"started_utc"=>string(now(UTC)),
        "steps"=>Dict{String,Any}(),"exact_certificate_verified"=>false,
        "lean_kernel_verified"=>false,"julia_version"=>string(VERSION),
        "solver_runs"=>Dict{String,Any}()))
end

function plain_result(r)
    (status=r.status,primal_status=r.primal_status,raw_status=r.raw_status,
     solve_seconds=r.solve_seconds,has_values=r.has_values,lambda=r.lambda,
     matrices=r.matrices,multiplier=r.multiplier)
end

function sparse_support(system,lambda)
    selected = collect(eachindex(system.blocks))
    result = solve_template(system;lambda,seconds=120.0,silent=true)
    result.has_values || error("no candidate at fixed stability parameter")
    for pass in 1:2
        priorities = sort(selected;by=b -> tr(result.matrices[findfirst(==(b),selected)]))
        for b in priorities
            candidate = filter(!=(b),selected)
            trial = solve_template(select_blocks(system,candidate);lambda,seconds=10.0,silent=true)
            if trial.status=="OPTIMAL" && trial.has_values
                selected,result = candidate,trial
                println("support: removed block $b, remaining $(length(selected))")
            end
        end
    end
    (system=select_blocks(system,selected),selected=selected,matrices=result.matrices,
     multiplier=result.multiplier)
end

function rational_image(B,rank,digits)
    eig = eigen(Symmetric(B))
    image = eig.vectors[:,end-rank+1:end]
    rows = Int[]
    for i in axes(image,1)
        candidate = [rows;i]
        LinearAlgebra.rank(image[candidate,:];atol=1e-8)>length(rows) && push!(rows,i)
        length(rows)==rank && break
    end
    image = image/image[rows,:]
    den = big(10)^digits
    [round(BigInt,x*den)//den for x in image]
end

function selected_n4_reduction(system,optimal,lambda)
    support = sparse_support(system,lambda)
    length(support.selected)==8 || error("N4 support selection did not reproduce eight blocks")
    original = support.system
    mainblocks = findall(b -> b.weight_kind==:main,original.blocks)
    smallblocks = findall(b -> b.weight_kind!=:main,original.blocks)
    attempts = 0
    for source in (:optimal,:fixed),digits in 0:3,mb in mainblocks,sb in smallblocks
        length(original.blocks[mb].vectors)==5 && length(original.blocks[sb].vectors)==2 || continue
        matrices = source==:optimal ? optimal[support.selected] : support.matrices
        transforms = [Matrix{Rational{BigInt}}(I,length(b.vectors),length(b.vectors)) for b in original.blocks]
        transforms[mb] = rational_image(matrices[mb],3,digits)
        transforms[sb] = rational_image(matrices[sb],1,digits)
        candidate = transform_bases(original,transforms)
        trial = solve_template(candidate;lambda,seconds=10.0,epsilon=1e-6,silent=true)
        attempts += 1
        if trial.status=="OPTIMAL" && trial.has_values
            order = [sort(mainblocks;by=b -> Dict(1=>1,5=>2,3=>3)[length(candidate.blocks[b].vectors)]);
                     sort(smallblocks;by=b -> length(candidate.blocks[b].vectors)==1 ? 1 : b<sb ? 0 : 2)]
            return (system=select_blocks(candidate,order),matrices=trial.matrices[order],
                    multiplier=trial.multiplier,selected=support.selected,transforms=transforms,
                    attempts=attempts)
        end
    end
    error("N4 selected rational kernel candidates exhausted")
end

function fitted_candidate(system,matrices,multiplier,lambda,scale_factor)
    scaled = CoefficientSystem(system.blocks,system.coordinates,system.multiplier_basis,system.rows,
        system.matrix,scale_factor*system.target,scale_factor*system.distance)
    a = Float64.(scaled.matrix)
    rhs = Float64.(scaled.target-lambda*scaled.distance)
    factors = max.(maximum(abs.(a);dims=2)[:,1],abs.(rhs),1.0)
    gcount = length(system.coordinates)
    initial = [Float64(scale_factor)*matrices[b][i,j] for (b,i,j) in system.coordinates]
    q0 = Float64(scale_factor).*multiplier
    gram0 = initial+pinv(a[:,1:gcount]./factors)*((rhs-a[:,gcount+1:end]*q0-a[:,1:gcount]*initial)./factors)
    result = solve_template(scaled;lambda,seconds=600.0,epsilon=1e-6,
                            reference=[gram0;q0],silent=true)
    result.has_values || error("reduced least-squares SDP returned no numerical candidate")
    (system=scaled,result=plain_result(result))
end

function reproduce(directory;export_sources=true)
    config = TOML.parsefile(joinpath(directory,"instance.toml"))
    n,d = config["dimension"],config["relaxation_order"]
    reset_log!(n)
    logpath = joinpath(directory,"pipeline_run.toml")
    active_log_path[] = abspath(logpath)
    started = time_ns()
    try
        problem = timed_step!("target_construction", () -> build_problem(n))
        blocks = timed_step!("group_construction", () -> reduced_blocks(n,d))
        run_record["template_statistics"] = Dict(
            "dimension"=>n,"variables"=>n*n,"relaxation_order"=>d,
            "degree_bound"=>2d,"target_degree"=>degree(problem.gap),
            "gram_blocks"=>length(blocks),"block_labels"=>[b.label for b in blocks],
            "block_dimensions"=>[length(b.vectors) for b in blocks],
            "weight_kinds"=>[string(b.weight_kind) for b in blocks])
        write_run_log!(logpath)
        if get(config,"save_construction_checkpoints",false)
            serialize(joinpath(directory,"reduced_blocks.jls"),blocks)
        end
        system = timed_step!("coefficient_system", () -> build_coefficient_system(problem,blocks,d))
        merge!(run_record["template_statistics"],Dict(
            "coefficient_rows"=>size(system.matrix,1),
            "coefficient_columns"=>size(system.matrix,2),
            "gram_coordinates"=>length(system.coordinates),
            "equality_multiplier_coordinates"=>length(system.multiplier_basis)))
        if get(config,"save_construction_checkpoints",false)
            serialize(joinpath(directory,"coefficient_system.jls"),system)
            open(joinpath(directory,"template_statistics.toml"),"w") do io
                TOML.print(io,run_record["template_statistics"])
            end
        end
        write_run_log!(logpath)
        chosen = nothing
        for level in (1,2)
            selected = level==1 ? findall(b -> b.weight_kind in (:main,:single),blocks) : collect(eachindex(blocks))
            candidate = select_blocks(system,selected)
            result = timed_step!("SOS_numerical_solve_level$level", () -> solve_template(candidate;seconds=3600.0))
            record = plain_result(result)
            run_record["solver_runs"]["level$level"] = Dict(
                "termination_status"=>result.status,"primal_status"=>result.primal_status,
                "raw_status"=>result.raw_status,"solve_seconds"=>result.solve_seconds,
                "has_values"=>result.has_values,"time_limit_seconds"=>3600,
                "optimizer_threads"=>8,"lambda"=>result.has_values ? result.lambda : "unavailable")
            serialize(joinpath(directory,"level$(level)_numerical.jls"),(system=candidate,result=record))
            write_run_log!(logpath)
            if result.has_values && result.lambda>0
                chosen = (level=level,system=candidate,result=record)
                break
            end
        end
        chosen===nothing && error("template hierarchy returned no positive candidate")
        run_record["selected_template_level"] = chosen.level
        run_record["template_solver_status"] = chosen.result.status
        lambda = n==4 ? big(config["paper_lambda_numerator"])//big(config["paper_lambda_denominator"]) :
            big(floor(Int,chosen.result.lambda*0.75*100))//big(100)
        reduction = timed_step!("selected_kernel_and_block_reduction", () -> begin
            if n==4
                selected_n4_reduction(chosen.system,chosen.result.matrices,lambda)
            else
                compressed = compress_leading_face(chosen.system,n,d)
                trial = solve_template(compressed;lambda,epsilon=1e-6,seconds=600.0,silent=true)
                trial.has_values || error("selected face has no numerical candidate")
                (system=compressed,matrices=trial.matrices,multiplier=trial.multiplier)
            end
        end)
        scale_factor = n==4 ? big(13) : big(1)
        fit = timed_step!("reduced_SDP_least_squares", () -> fitted_candidate(reduction.system,
            reduction.matrices,reduction.multiplier,lambda,scale_factor))
        run_record["fit_solver_status"] = fit.result.status
        run_record["solver_runs"]["least_squares_fit"] = Dict(
            "termination_status"=>fit.result.status,"primal_status"=>fit.result.primal_status,
            "raw_status"=>fit.result.raw_status,"solve_seconds"=>fit.result.solve_seconds,
            "has_values"=>fit.result.has_values,"time_limit_seconds"=>600,
            "optimizer_threads"=>8,"epsilon"=>1e-6)
        run_record["lambda"] = string(lambda)
        serialize(joinpath(directory,"fitted_numerical.jls"),
            (fit=fit,reduction=reduction,lambda=lambda,scale_factor=scale_factor))
        numeric = timed_step!("equality_gauge_fill", () -> fill_equality_gauges(fit.system,fit.result.matrices,n))
        recovered = timed_step!("rational_recovery", () -> begin
            result = sequential_recover(fit.system,numeric,n,2d,lambda;decimal_digits=12)
            matrices = [B./scale_factor for B in result.matrices]
            merge(result,(matrices=matrices,decompositions=exact_ldlt.(matrices),
                coordinates=result.coordinates./scale_factor,multiplier=result.multiplier./scale_factor))
        end)
        serialize(joinpath(directory,"recovered_certificate.jls"),(system=reduction.system,recovered=recovered))
        write_run_log!(logpath)
        verification = timed_step!("independent_exact_verification", () -> independently_verify(problem,reduction.system,recovered))
        serialize(joinpath(directory,"exact_certificate.jls"),(system=reduction.system,recovered=recovered,verification=verification))
        write_exact_data(joinpath(directory,"exact_certificate.toml"),n,reduction.system,recovered)
        run_record["exact_certificate_verified"] = true
        if export_sources
            timed_step!("Lean_generation", () -> export_lean(directory,problem,reduction.system,recovered,verification))
        end
        return recovered
    finally
        run_record["total_wall_seconds"] = (time_ns()-started)/1e9
        run_record["peak_process_rss_bytes"] = Int(Sys.maxrss())
        write_run_log!(logpath)
        active_log_path[] = nothing
    end
end

end
