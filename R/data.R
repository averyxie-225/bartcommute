#' BART commutes to downtown berkeley
#' 
#' The last trip from every station that arrives at downtown berkeley before 8:45am on 18th November 2026.
#' @format A dataframe with 50 rows and 12 columns: 
#' \describe{
#' \item{orig}{Abbreviation of the station the trip starts.}
#' \item{dest}{Abbreviation of the station the trip ends.}
#' \item{depart}{The time on 18th November 2026 that the the trip leaves `orig` in pacific time.}
#' \item{arrive}{The time on 18th November 2026 that the the trip arrives at `dest` in pacific time.}
#' \item{minutes}{Length of the trip (min).}
#' \item{fare}{One-way adult fare (USD).}
#' \item{transfers}{Number of times you need to transfer.}
#' \item{name}{Full name of the station.}
#' \item{city}{City the station is in.}
#' \item{county}{County the station is in.}
#' \item{lat}{Latitude of the station (degrees).}
#' \item{lon}{Longitude of the station (degrees).}
#' }
#' @source BART Legacy API (<https://api.bart.gov/docs/overview/index.aspx>),
#'   `stn.aspx?cmd=stns` and `sched.aspx?cmd=arrive`, requested on
#'   November 18, 2026 with `data-raw/commutes.R`.
"commutes"