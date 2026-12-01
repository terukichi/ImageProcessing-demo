#====================================================
#  unsharp_masking.jl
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
pgm_masked = unsharpMasking(pgm_img, 9)

save("./output/unsharpMasking.pgm", pgm_masked)
println("./output/unsharpMasking.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_masked = unsharpMasking(ppm_img, 9)

save("./output/unsharpMasking.ppm", ppm_masked)
println("./output/unsharpMasking.ppm was saved")
