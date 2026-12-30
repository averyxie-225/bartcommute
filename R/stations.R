#' List all BART stations
#' 
#' Request the list of BART stations from the BART API
#'
#' @param key a BART API key. 
#' @returns A data frame with one row per station and columns `abbr`, `name`, `city`, `county`, `lat`, and `lon`(`lat` and `lon` numeric)
#' @examples
#' bart_stations
#' @importFrom dplyr .data
#' @export
bart_stations <- function(key = "MW9S-E7SL-26DU-VV8V") {
  resp<- httr2::request("https://api.bart.gov/api/stn.aspx")|>
    httr2::req_url_query(cmd = "stns") |>
    httr2::req_url_query(key = key) |>
    httr2::req_url_query(json = "y") |>
    httr2::req_perform()
  stn_data <- httr2::resp_body_json(resp, simplifyVector = TRUE)
  stations <- stn_data$root$stations$station

  stations |>
     dplyr::select("abbr", "name", "city", "county", lat = "gtfs_latitude", lon = "gtfs_longitude") |>
    dplyr::mutate(lat = as.numeric(.data$lat),
                  lon = as.numeric(.data$lon))
}