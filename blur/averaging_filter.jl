#====================================================
#  averaging_filter.jl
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
pgm_filtered = averagingFilter(pgm_img)

save("./output/averagingFilter.pgm", pgm_filtered)
println("./output/averagingFilter.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = averagingFilter(ppm_img)

save("./output/averagingFilter.ppm", ppm_filtered)
println("./output/averagingFilter.ppm was saved")
