#====================================================
#  zero_padding.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO
using ImageProcessing

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")
pgm_filtered = zeroPadding(pgm_img)

save("./output/zeroPadding.pgm", pgm_filtered)
println("./output/zeroPadding.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = zeroPadding(ppm_img)

save("./output/zeroPadding.ppm", ppm_filtered)
println("./output/zeroPadding.ppm was saved")
