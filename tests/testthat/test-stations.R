test_that("bart_stations() returns six columns in order with numeric lat and lon", {
  stations <- bart_stations()
  expect_equal(names(stations), c("abbr", "name", "city", "county", "lat", "lon"))
  expect_type(stations$lat, "double")
  expect_type(stations$lon, "double")
})
