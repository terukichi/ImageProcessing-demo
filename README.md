# ImageProcessing-demo

<div align="left">
  <a href="https://img.shields.io/badges">
    <img alt="MIT_License" src="https://img.shields.io/badge/License-MIT-green" /></a>
    <a href="https://img.shields.io/badges">
    <img alt="Language" src="https://img.shields.io/badge/language-julia-violet" /></a>
</div>

This repository is example of [ImageProcessing](https://github.com/terukichi/ImageProcessing)'s usage.

## Installation & Pre-process

1. Clone this repository

```shell
git clone https://github.com/terukichi/ImageProcessing-demo.git
```

2. Move to the Directory

```shell
cd ./ImageProcessing-demo/
```

3. Install [ImageProcessing](https://github.com/terukichi/ImageProcessing)

```julia
julia make_project.jl
```

4. Put your image file as `input.pgm` and `input.ppm` in `./input/`

## Usage

### Blur

```julia
julia --project=. ./blur/averaging_filter.jl
```

```julia
julia --project=. ./blur/gaussian_filter.jl
```

```julia
julia --project=. ./blur/lowpass_filter.jl
```

### Edge

```julia
julia --project=. ./edge/highpass_filter.jl
```

```julia
julia --project=. ./edge/laplacian_filter.jl
```

```julia
julia --project=. ./edge/sobel_filter.jl
```

### Binaryzation

```julia
julia --project=. ./binaryzation/k-means_binaryzation.jl
```

```julia
julia --project=. ./binaryzation/normal_binaryzation.jl
```

```julia
julia --project=. ./binaryzation/save_as_pbm.jl
```

### Region Segmentation

```julia
julia --project=. ./region_seg/k-means_region_seg.jl
```

### Others

```julia
julia --project=. ./others/bandpass_filter.jl
```

```julia
julia --project=. ./others/unsharp_masking.jl
```

```julia
julia --project=. ./others/zero_padding.jl
```
