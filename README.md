# Property Damage due to Geology and Depth of Earthquake

[Final Blog Post](https://kloo49.github.io/earthquake-statistics/reports/blog-post.html)

This project aims to link the statistical relationship between earthquakes in the continental United States with geology and epicenter depth.

![USGS Geology data](images/USGS__1.jpg)
Geology for continental United States by USGS.

## Data
- Earthquake data from Jan-01-2016 to Oct-31-2026 of magnitude of at least 3.0 is from the USGS, specifically for continental United States. This analysis focuses on the earthquake's depth, latitude, longitude, and magnitude.
- `GeMS_shapefiles`: Geologic Map Schema of continental United States
- `tl_2026_us_state`: US Census Bureau [TIGER/Line shapefile](https://www.census.gov/geographies/mapping-files/time-series/geo/tiger-line-file.html) of US state boundaries

## Repo Structure
```
.
├── _quarto.yml
├── 1_clean-data.R
├── data
│   ├── GeMS_shapefiles # CONUS geologic map schema
│   └── tl_2026_us_state # US State shapefile
├── docs
│   └── reports
│       └── blog-post.html
├── images
│   ├── earthquake-magnitude-2.png
│   └── USGS__1.jpg
├── README.md
└── reports
    └── blog-post.qmd
```

## How to use this repo
1. Start by loading and cleaning the data in `1_clean-data.R`
2. Run the analysis in `reports/blog-post.qmd`

## Contributors
Author: Kelly Loo\
Instructor: Max Czapanskiy\
Teaching Assistant: Sloane Stephenson

## References
* ANSS. Continental United States 2016-2026. *Comprehensive Catalog*. U.S. Geological Survey.
* Horton, J.D., 2026, Geologic Map Schema (GeMS) version of the State Geologic Map Compilation (SGMC) geodatabase of the conterminous United States: U.S. Geological Survey data release, https://doi.org/10.5066/P1A3DQZK.
* LePan, N. (2021, January 25). Visualizing the power and frequency of earthquakes. Visual Capitalist. https://www.visualcapitalist.com/visualizing-the-power-and-frequency-of-earthquakes/ 
* Yaghmaei, N. (Ed.). (2020). *Human cost of disasters: An overview of the last 20 years, 2000-2019*. UN Office for Disaster Risk Reduction.