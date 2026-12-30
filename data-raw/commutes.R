## code to prepare `commutes` dataset goes here
devtools::load_all()
library(dplyr)

stations <- bart_stations()

trips <- lapply(stations$abbr, bart_trip) |>
  bind_rows()

commutes <- trips |>
  left_join(stations, by = c("orig" = "abbr"))
   
usethis::use_data(commutes, overwrite = TRUE)
