#====================================================
#  k-means_region_seg.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO
using ImageProcessing.RegionSegmentation

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")
pgm_filtered = kmeansRegionSegmentation(pgm_img, 5)

save("./output/kmeansRegionSegmentation.pgm", pgm_filtered)
println("./output/kmeansRegionSegmentation.pgm was saved")

ppm_img = load("./input/input.ppm")
ppm_filtered = kmeansRegionSegmentation(ppm_img, 5)

save("./output/kmeansRegionSegmentation.ppm", ppm_filtered)
println("./output/kmeansRegionSegmentation.ppm was saved")
