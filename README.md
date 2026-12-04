# Property Damage due to Geology and Depth of Earthquake

[Final Blog Post](https://kloo49.github.io/earthquake-statistics/reports/blog-post.html)

This project aims to link the statistical relationship between earthquakes in the United States with geology and epicenter depth, and its effect on property damage.

![USGS Geology data](images/USGS__1.jpg)
Geology for continental United States by USGS.

## Data
- Earthquake data from Jan-01-2016 to Oct-31-2026 of magnitude of at least 3.0 is from the USGS, specifically for continental United States. This analysis focuses on the earthquake's depth, latitude, longitude, and magnitude.

## Repo Structure
```
.
├── _quarto.yml
├── data
│   └── USGS__1.tif
├── docs
│   └── reports
│       └── blog-post.html
├── images
│   └── USGS__1.jpg
├── README.md
└── reports
    └── blog-post.qmd
```

## How to use this repo
1. Start by loading and cleaning the data in `1_clean-data.R`

## Contributors
Author: Kelly Loo\
Instructor: Max Czapanskiy\
Teaching Assistant: Sloane Stephenson

## References
<!-- EQ data -->

<!-- Geology data -->
Horton, J.D., 2026, Geologic Map Schema (GeMS) version of the State Geologic Map Compilation (SGMC) geodatabase of the conterminous United States: U.S. Geological Survey data release, https://doi.org/10.5066/P1A3DQZK.