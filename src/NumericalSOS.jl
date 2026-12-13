module NumericalSOS

using JuMP, MosekTools, LinearAlgebra
using ..InvariantCoefficients

export solve_template

function solve_template(system::CoefficientSystem; lambda=nothing, seconds=3600.0,
                        epsilon=0.0, logfile=nothing, silent=false, trace_weights=nothing,
                        reference=nothing)
    reference === nothing || (reference = Float64.(reference))
    model = Model(MosekTools.Optimizer)
    silent && set_silent(model)
    set_optimizer_attribute(model,"MSK_DPAR_OPTIMIZER_MAX_TIME",Float64(seconds))
    set_optimizer_attribute(model,"MSK_IPAR_NUM_THREADS",8)
    if reference !== nothing
        for parameter in ("MSK_DPAR_INTPNT_CO_TOL_PFEAS", "MSK_DPAR_INTPNT_CO_TOL_DFEAS",
                          "MSK_DPAR_INTPNT_CO_TOL_REL_GAP")
            set_optimizer_attribute(model,parameter,1e-11)
        end
    end
    logfile === nothing || set_optimizer_attribute(model,"MSK_SPAR_LOG_FILE",logfile)
    matrices = [@variable(model,[1:length(b.vectors),1:length(b.vectors)],PSD)
                for b in system.blocks]
    if epsilon > 0
        for B in matrices
            @constraint(model,B-epsilon*I in PSDCone())
        end
    end
    gram = [matrices[b][i,j] for (b,i,j) in system.coordinates]
    q = @variable(model,[1:length(system.multiplier_basis)])
    variables = [gram;q]
    if lambda === nothing
        lam = @variable(model)
        @objective(model,Max,lam)
    else
        lam = Float64(lambda)
        if reference !== nothing
            objective_scale = max(maximum(abs,reference;init=0.0),1.0)
            @objective(model,Min,sum(((variables[i]-reference[i])/objective_scale)^2
                                      for i in eachindex(variables)))
        elseif trace_weights !== nothing
            @objective(model,Min,sum(trace_weights[b]*tr(matrices[b]) for b in eachindex(matrices)))
        else
            @objective(model,Min,0.0)
        end
    end
    for r in eachindex(system.rows)
        row = Float64.(system.matrix[r,:])
        factor = max(maximum(abs,row;init=0.0),abs(Float64(system.target[r])),
                     abs(Float64(system.distance[r])),1.0)
        @constraint(model,sum((row[i]/factor)*variables[i] for i in eachindex(row)) ==
            Float64(system.target[r])/factor-lam*(Float64(system.distance[r])/factor))
    end
    optimize!(model)
    ok = has_values(model)
    (
        status=string(termination_status(model)),
        primal_status=string(primal_status(model)),
        raw_status=raw_status(model),
        solve_seconds=solve_time(model),
        has_values=ok,
        lambda=ok ? value(lam) : nothing,
        matrices=ok ? value.(matrices) : nothing,
        multiplier=ok ? value.(q) : nothing,
        model=model,
    )
end

end
