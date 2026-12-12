# This file is a part of Julia. License is MIT: https://julialang.org/license

## dummy stub for https://github.com/JuliaBinaryWrappers/libpicosat_jll.jl
#
# libpicosat is bundled for the SAT-based dependency resolver in Pkg. It is
# not part of Julia's public interface and may stop being bundled in a future
# release; a package that needs PicoSAT should depend on libpicosat_jll from
# the General registry as usual.

baremodule libpicosat_jll
using Base, Libdl

export libpicosat

# These get calculated in __init__()
const PATH = Ref("")
const PATH_list = String[]
const LIBPATH = Ref("/usr/lib")
const LIBPATH_list = String["/usr/lib"]
artifact_dir::String = "/usr"

const libpicosat_path = "/usr/lib/libpicosat.so"
const libpicosat = LazyLibrary(libpicosat_path)

function eager_mode()
    dlopen(libpicosat)
end
is_available() = true

# JLLWrappers path compatibility accessor
get_libpicosat_path() = libpicosat_path

if Base.generating_output()
    precompile(eager_mode, ())
    precompile(is_available, ())
end

end  # module libpicosat_jll
