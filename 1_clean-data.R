library(sf)          # vector handling
library(terra)       # raster handling
library(tidyverse)
library(tmap)        # map making
library(raster)
library(stars)

# USGS Earthquake data
earthquake <- read_csv("https://earthquake.usgs.gov/fdsnws/event/1/query.csv?starttime=2016-01-01%2000:00:00&endtime=2026-10-31%2000:00:00&maxlatitude=50&minlatitude=24.6&maxlongitude=-65&minlongitude=-125&minmagnitude=3&orderby=time") |> 
  as_tibble() |> 
  filter(type =='earthquake') |> 
  dplyr::select(!c('horizontalError','depthError','magError','place','updated')) |> 
  st_as_sf(coords = c('longitude','latitude'), crs = 4326)

# USGS geology data
multiunitpolys <- st_read('data/GeMS_shapefiles/MapUnitPolys.shp') |> 
  # Add column to consolidate rock type
  mutate(type = word(Symbol)) |> 
  st_transform(crs = st_crs(earthquake)) |> 
  # remove commas
  mutate(type = str_remove(type,','))

# Since the geology data is only continental US, we remove everything else
state <- st_read('data/tl_2026_us_state/tl_2026_us_state.shp') |> 
    st_transform(crs = st_crs(earthquake))
state_crop <- st_crop(state, st_bbox(multiunitpolys))

st_write(earthquake,"output/earthquake.shp", delete_dsn = TRUE)
st_write(multiunitpolys,"output/multiunitpolys.shp", delete_dsn = TRUE)
st_write(state_crop,"output/conus.shp", delete_dsn = TRUE)
