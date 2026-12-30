test_that("bart_trip() returns one row with the right columns", {
  trip <- bart_trip("MLBR")
  expect_equal(nrow(trip), 1)
  expect_equal(names(trip), c("orig", "dest", "depart", "arrive",
                              "minutes", "fare", "transfers"))
})

test_that("bart_trip() returns columns of the right types", {
  trip <- bart_trip("MLBR")
  expect_type(trip$orig, "character")
expect_equal(class(trip$depart)[1], "POSIXct")
  expect_equal(class(trip$arrive)[1], "POSIXct")
  expect_type(trip$minutes, "double")
  expect_type(trip$fare, "double")
  expect_type(trip$transfers, "double")
})

test_that("bart_trip() arrives by arrive_by", {
  trip <- bart_trip("MLBR")
  deadline <- lubridate::mdy_hm("11/18/2026 8:45 AM", tz = "America/Los_Angeles")
  expect_true(trip$arrive <= deadline)
})

test_that("bart_trip() minutes matches the time between depart and arrive", {
  trip <- bart_trip("MLBR")
  expect_equal(trip$minutes,
               as.numeric(difftime(trip$arrive, trip$depart, units = "mins")))
})

test_that("bart_trip() counts no transfers from MLBR", {
  expect_equal(bart_trip("MLBR")$transfers, 0)
})

test_that("bart_trip() counts one transfer from DUBL", {
  expect_equal(bart_trip("DUBL")$transfers, 1)
})

test_that("bart_trip() errors when orig isn't a single string", {
  expect_error(bart_trip(c("MLBR", "DUBL")), "single string")
})

test_that("bart_trip() errors for a station that doesn't exist", {
  expect_error(bart_trip("XXXX"), "HTTP 400")
})

test_that("bart_trip() returns a free, zero-minute trip from DBRK to DBRK", {
  trip <- bart_trip("DBRK")
  expect_equal(nrow(trip), 1)
  expect_equal(trip$minutes, 0)
  expect_equal(trip$fare, 0)
  expect_equal(trip$transfers, 0)
})