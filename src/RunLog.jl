module RunLog

using Dates, TOML

export timed_step!, write_run_log!, run_record, active_log_path

const active_log_path = Ref{Union{Nothing,String}}(nothing)

const run_record = Dict{String,Any}(
    "started_utc" => string(now(UTC)),
    "steps" => Dict{String,Any}(),
)

function __init__()
    empty!(run_record)
    merge!(run_record,Dict("started_utc"=>string(now(UTC)),"steps"=>Dict{String,Any}()))
end

function process_rss_bytes(pid::Integer=getpid())
    status = "/proc/$(pid)/status"
    isfile(status) || return 0
    for line in eachline(status)
        if startswith(line, "VmRSS:")
            return parse(Int, split(line)[2]) * 1024
        end
    end
    0
end

function timed_step!(name::AbstractString, f::Function)
    started = now(UTC)
    t0 = time_ns()
    peak = process_rss_bytes()
    run_record["steps"][String(name)] = Dict("status"=>"running","started_utc"=>string(started))
    active_log_path[] === nothing || write_run_log!(active_log_path[])
    println("START $name at $started UTC")
    flush(stdout)
    task = @async f()
    while !istaskdone(task)
        peak = max(peak, process_rss_bytes())
        sleep(0.05)
    end
    try
        value = fetch(task)
        peak = max(peak, process_rss_bytes())
        run_record["steps"][String(name)] = Dict(
        "status" => "completed",
        "started_utc" => string(started),
        "finished_utc" => string(now(UTC)),
        "wall_seconds" => (time_ns()-t0)/1e9,
        "sampled_step_rss_bytes" => peak,
        "peak_process_rss_bytes" => Int(Sys.maxrss()),
        "peak_scope" => "process lifetime through end of this stage",
        )
        active_log_path[] === nothing || write_run_log!(active_log_path[])
        println("DONE $name in $((time_ns()-t0)/1e9) seconds")
        flush(stdout)
        value
    catch err
        run_record["steps"][String(name)] = Dict(
            "status" => "failed", "error" => sprint(showerror,err),
            "wall_seconds" => (time_ns()-t0)/1e9,
            "peak_process_rss_bytes" => Int(Sys.maxrss()))
        active_log_path[] === nothing || write_run_log!(active_log_path[])
        rethrow()
    end
end

function mark_pending!(name::AbstractString, reason::AbstractString)
    run_record["steps"][String(name)] = Dict("status" => "not_run", "reason" => String(reason))
end

function write_run_log!(path::AbstractString)
    run_record["updated_utc"] = string(now(UTC))
    open(path, "w") do io
        TOML.print(io, run_record)
    end
end

end
