#' Plan a BART trip arriving at a given time
#' 
#' Request the last BART trip from `orig` to `dest` that arrives by `arrive_by` and departs by `depart` on `date`.
#' 
#' @param orig Abbreviation of the station that the trip starts from. 
#' @param dest Abbreviation of the station that the trip ends with, default to downtown berkeley.
#' @param arrive_by Time that the BART must arrive.
#' @param date Date the trip start. 
#' @param key A BART API key. 
#' @returns A data frame with one row and columns `orig`, `dest`, `arrive`, `depart`, `minutes`, `fare`, `transfers`.
#' @examples
#' bart_trip("MLBR")
#' @export
bart_trip <- function(orig, dest = "DBRK", arrive_by = "8:45am",
                      date = "11/18/2026", key = "MW9S-E7SL-26DU-VV8V") {
  if (length(orig) != 1) {
    stop("`orig` must be a single string, not ", length(orig), " strings.")
  }
  if (orig == dest){
     no_time <- as.POSIXct(NA, tz = "America/Los_Angeles")
    return(dplyr::tibble(orig = orig, dest = dest,depart = no_time, arrive = no_time, minutes = 0, fare = 0, transfers = 0))
  }
  resp <- httr2::request("https://api.bart.gov/api/sched.aspx")|>
    httr2::req_url_query(cmd ="arrive")|>
    httr2::req_url_query(orig = orig)|>
    httr2::req_url_query(dest = dest)|>
    httr2::req_url_query(date = date)|>
    httr2::req_url_query(time = arrive_by)|>
    httr2::req_url_query(b = 0)|>
    httr2::req_url_query(a = 0)|>
    httr2::req_url_query(key = key)|>
    httr2::req_url_query(json = "y")|>
    httr2::req_perform()
  trip_data <- httr2::resp_body_json(resp, simplifyVector = TRUE)
  trip <- trip_data$root$schedule$request$trip
  clipper <- dplyr::filter(trip$fares$fare, .data$`@class` == "clipper")
  n_legs <- if (is.data.frame(trip$leg)) nrow(trip$leg) else 1
  dplyr::tibble(
    orig      = trip$`@origin`,
    dest      = trip$`@destination`,
    depart    = lubridate::mdy_hm(paste(trip$`@origTimeDate`, trip$`@origTimeMin`),
                                  tz = "America/Los_Angeles"),
    arrive    = lubridate::mdy_hm(paste(trip$`@destTimeDate`, trip$`@destTimeMin`),
                                  tz = "America/Los_Angeles"),
    minutes   = as.numeric(trip$`@tripTime`),
    fare      = as.numeric(clipper$`@amount`),
    transfers = n_legs - 1
  )
}

  