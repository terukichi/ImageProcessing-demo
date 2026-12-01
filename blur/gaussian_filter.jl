#====================================================
#  gaussian_filter.jl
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
pgm_filtered = gaussianFilter(pgm_img)

save("./output/gaussianFilter.pgm", pgm_filtered)
println("./output/gaussianFilter.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = gaussianFilter(ppm_img)

save("./output/gaussianFilter.ppm", ppm_filtered)
println("./output/gaussianFilter.ppm was saved")
