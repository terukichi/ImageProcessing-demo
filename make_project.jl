#====================================================
#  make_project.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using Pkg

Pkg.activate("./")

Pkg.add(url="https://github.com/terukichi/ImageProcessing.git")
Pkg.activate()

if !isdir("./input/")
    mkdir("./input/")
end
