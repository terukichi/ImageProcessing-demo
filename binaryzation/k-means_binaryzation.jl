#====================================================
#  k-means_binaryzation.jl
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
pgm_filtered = kmeansBinaryzation(pgm_img)

save("./output/kmeansBinaryzation.pgm", pgm_filtered)
println("./output/kmeansBinaryzation.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = kmeansBinaryzation(ppm_img)

save("./output/kmeansBinaryzation.ppm", ppm_filtered)
println("./output/kmeansBinaryzation.ppm was saved")
