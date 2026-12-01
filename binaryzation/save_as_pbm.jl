#====================================================
#  save_as_pbm.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")

save("./output/normalBinaryzation.pbm", pgm_img)
println("./output/normalBinaryzation.pbm was saved")

ppm_img = load("./input/input.ppm")

save("./output/normalBinaryzation.pbm", ppm_img)
println("./output/normalBinaryzation.pbm was saved")
