#====================================================
#  sobel_filter.jl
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
pgm_filtered_H = sobelFilterHorizontal(pgm_img)

save("./output/sobelFilterHorizontal.pgm", pgm_filtered_H)
println("./output/sobelFilterHorizontal.pgm was saved")

pgm_filtered_V = sobelFilterVertical(pgm_img)

save("./output/sobelFilterVertical.pgm", pgm_filtered_V)
println("./output/sobelFilterVertical.pgm was saved")

pgm_filtered_G = sobelFilterGradient(pgm_img)

save("./output/sobelFilterGradient.pgm", pgm_filtered_G)
println("./output/sobelFilterGradient.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered_H = sobelFilterHorizontal(ppm_img)

save("./output/sobelFilterHorizontal.ppm", ppm_filtered_H)
println("./output/sobelFilterHorizontal.ppm was saved")

ppm_filtered_V = sobelFilterVertical(ppm_img)

save("./output/sobelFilterVertical.ppm", ppm_filtered_V)
println("./output/sobelFilterVertical.ppm was saved")

ppm_filtered_G = sobelFilterGradient(ppm_img)

save("./output/sobelFilterGradient.ppm", ppm_filtered_G)
println("./output/sobelFilterGradient.ppm was saved")
