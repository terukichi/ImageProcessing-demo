#====================================================
#  normal_binaryzation.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO
using ImageProcessing.Binaryzation

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")
pgm_filtered = normalBinaryzation(pgm_img, 128)

save("./output/normalBinaryzation.pgm", pgm_filtered)
println("./output/normalBinaryzation.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = normalBinaryzation(ppm_img, 128)

save("./output/normalBinaryzation.ppm", ppm_filtered)
println("./output/normalBinaryzation.ppm was saved")
