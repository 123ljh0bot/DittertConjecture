using DittertPaperReproduction.Pipeline

function main(instance_directory,args=String[])
    reproduce(instance_directory;export_sources=!("--certificate-only" in args))
end
