library(sf)          # vector handling
library(terra)       # raster handling
library(tidyverse)
library(tmap)        # map making
library(raster)
library(stars)

geology_rast <- rast('data/USGS__1.tif')

multiunitpolys <- st_read('data/GeMS_shapefiles/MapUnitPolys.shp') |> 
  # Add column to consolidate rock type
  mutate(type = word(Symbol)) |> 
  st_transform(multiunitpolys, crs = 4326) |> 
  # remove commas
  mutate(type = str_remove(type,','))

tm_shape(multiunitpolys) +
  tm_polygons(fill = 'type',
              fill.legend = tm_legend('Rock Type'))

earthquake <- read_csv("https://earthquake.usgs.gov/fdsnws/event/1/query.csv?starttime=2016-01-01%2000:00:00&endtime=2026-10-31%2000:00:00&maxlatitude=50&minlatitude=24.6&maxlongitude=-65&minlongitude=-125&minmagnitude=3&orderby=time") |> 
  as_tibble() |> 
  filter(type =='earthquake') |> 
  dplyr::select(!c('horizontalError','depthError','magError','place','updated')) # troubleshoot

earthquake_sf <- st_as_sf(earthquake, coords = c('longitude','latitude'), crs = 4326)

st_crs(multiunitpolys) == st_crs(earthquake_sf)

earthquake_geology <- st_join(multiunitpolys, earthquake_sf, left = FALSE) # troubleshoot


# statistical model - Bernoulli