#====================================================
#  highpass_filter.jl
#
#  Copyright (c) 2026 terukichi
#
#  This project is licensed under the MIT License.
#  See the LICENSE file.
====================================================#
using ImageProcessing.IO
using ImageProcessing.FrequencyFilter

if !isdir("./output/")
    mkdir("./output/")
end

pgm_img = load("./input/input.pgm")
pgm_fft = fft(pgm_img)
pgm_filtered = highPassFilter(pgm_fft, 50)
pgm_ifft = ifft(pgm_filtered)

save("./output/highPassFilter.pgm", pgm_ifft)
println("./output/highPassFilter.pgm was saved")
