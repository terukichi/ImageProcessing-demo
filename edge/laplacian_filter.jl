#====================================================
#  laplacian_filter.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO
using ImageProcessing.Filter

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")
pgm_filtered = laplacianFilter(pgm_img)

save("./output/laplacianFilter.pgm", pgm_filtered)
println("./output/laplacianFilter.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = laplacianFilter(ppm_img)

save("./output/laplacianFilter.ppm", ppm_filtered)
println("./output/laplacianFilter.ppm was saved")
