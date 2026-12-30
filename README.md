# bartcommute
Avery Xie

<!--
About this file
&#10;This file renders to README.md, your repo's front page on GitHub. Render it
with the Preview button (or `quarto render project.qmd`), then commit and
push project.qmd, README.md, and man/figures/ (your plots). Change `title`
to your package's name, and leave the rest of the YAML as it is.
&#10;Fill in the five sections below as Part 5 of the assignment describes.
Give each plot's chunk a `fig-cap`: it becomes the plot's alt text.
&#10;The setup chunk loads your package with load_all(), so the README uses
your latest code. Load your other packages there too.
&#10;The README must render without the API: offline, and without a key. Your
analysis uses the data set you stored in Part 3. For anything that calls
the API, and for test() and check(), run it at the console, show the code
with `eval: false`, and paste the output below it in a plain code block:
&#10;
    ::: {.cell}
    &#10;    ```{.r .cell-code}
    your_function("input")
    ```
    :::
&#10;
    ```
    [the output you got at the console]
    ```
&#10;Never put an API key in this file. Comments like this one don't show up
on GitHub.
-->

## Overview

`bartcommute` wraps the [BART
API](https://api.bart.gov/docs/overview/index.aspx) to answer the
question: **Which BART stations could you live near and still reach a
9:00 am class at UC Berkeley, and what would the weekly commute cost?**

This package consist of **2 funtions** and 1 **dataset**:

`bart_stations()` list every BART station with its city, county,
longitude, and latitude

`bart_trip()` finds the last trip from the stations that arrives at
Downtown Berkeley by 8:45am with time, fare, and transfers

`commutes` stores the trip for all of the 50 stations

## Installation

``` r
remotes::install_github("averyxie-225/bartcommute")
```

## Usage

> The included `commutes` dataset and plots work offline. Live requests and tests depend on the BART Legacy API, which returned HTTP 403 during the portfolio check. The examples and test results below are from the original project.

`bart_stations()` returns one row per station

``` r
library(bartcommute)
head(bart_stations())
```

      abbr                         name          city       county      lat       lon
    1 12TH 12th St./Oakland City Center       Oakland      alameda 37.80377 -122.2715
    2 16TH             16th St./Mission San Francisco sanfrancisco 37.76506 -122.4197
    3 19TH             19th St./Oakland       Oakland      alameda 37.80835 -122.2686
    4 24TH             24th St./Mission San Francisco sanfrancisco 37.75247 -122.4181
    5 ANTC                      Antioch       Antioch Contra Costa 37.99539 -121.7804
    6 ASHB                        Ashby      Berkeley      alameda 37.85280 -122.2701

`bart_stations()` returns one row per trip that arrives at Downtown
Berkeley before 8:45am

``` r
bart_trip("MLBR")
```

    A tibble: 1 × 7
      orig  dest  depart              arrive              minutes  fare transfers
      <chr> <chr> <dttm>              <dttm>                <dbl> <dbl>     <dbl>
    1 MLBR  DBRK  2026-11-18 07:31:00 2026-11-18 08:31:00      60  6.95         0

`commutes` dataset holds that trip for every station

``` r
head(commutes)
```

     orig  dest  depart              arrive              minutes  fare transfers name       city  county   lat   lon
      <chr> <chr> <dttm>              <dttm>                <dbl> <dbl>     <dbl> <chr>      <chr> <chr>  <dbl> <dbl>
    1 12TH  DBRK  2026-11-18 08:32:00 2026-11-18 08:43:00      11  2.55         0 12th St./… Oakl… alame…  37.8 -122.
    2 16TH  DBRK  2026-11-18 08:13:00 2026-11-18 08:43:00      30  5.45         1 16th St./… San … sanfr…  37.8 -122.
    3 19TH  DBRK  2026-11-18 08:34:00 2026-11-18 08:43:00       9  2.55         0 19th St./… Oakl… alame…  37.8 -122.
    4 24TH  DBRK  2026-11-18 08:11:00 2026-11-18 08:43:00      32  5.5          1 24th St./… San … sanfr…  37.8 -122.
    5 ANTC  DBRK  2026-11-18 07:27:00 2026-11-18 08:31:00      64  7.35         1 Antioch    Anti… Contr…  38.0 -122.
    6 ASHB  DBRK  2026-11-18 08:41:00 2026-11-18 08:43:00       2  2.55         0 Ashby      Berk… alame…  37.9 -122.

## Analysis

Question: Which BART stations could you live near and still make a 9:00
am class on campus, and what would the commute cost you each week?

![Map of BART stations, colored by minutes to Downtown Berkeley for a
9:00 am class.](man/figures/README-map-1.png)

    # A tibble: 25 × 5
       name                         city       minutes  fare transfers
       <chr>                        <chr>        <dbl> <dbl>     <dbl>
     1 Downtown Berkeley            Berkeley         0  0            0
     2 Ashby                        Berkeley         2  2.55         0
     3 North Berkeley               Berkeley         2  2.55         0
     4 El Cerrito Plaza             El Cerrito       5  2.55         0
     5 MacArthur                    Oakland          5  2.55         0
     6 19th St./Oakland             Oakland          9  2.55         0
     7 El Cerrito del Norte         El Cerrito       9  2.55         0
     8 12th St./Oakland City Center Oakland         11  2.55         0
     9 Rockridge                    Oakland         12  2.55         1
    10 Richmond                     Richmond        13  2.55         0
    # ℹ 15 more rows

![Map of BART stations, colored by minutes to Downtown Berkeley for a
9:00 am class.](man/figures/README-map-2.png)

![Map of BART stations, colored by minutes to Downtown Berkeley for a
9:00 am class.](man/figures/README-map-3.png)

There are 2 stations that break the pattern the: SFO and Oakland
airport. The reason for this break of pattern. This is because BART
applies a special airport surcharge on top of the standard
distance-based fare.

I would prefer to live near stations Downtown Berkeley, Ashby and North
Berkeley. This is because these stations give me the shortest commute
time that ranges from 0 to 2 minutes and with the lowest weekly
commuting cost.

A limitation with these data is that they are expected times, however in
reality a lot of the rides might get delayed due to unexpected reasons.

## Testing

My tests test that…

**typical inputs**

- `bart_stations()` returns 6 columns with longitude and latitude as
  numeric
- `bart_trip()` returns one row with the right columns
- `bart_trip()` returns columns of the right types
- `bart_trip()` arrives by 8:45am
- `bart_trip()` minutes matches the time between depart and arrive

**edge cases**

- `bart_trip()` counts no transfers from MLBR
- `bart_trip()` counts one transfer from DUBL

**errors**

- `bart_trip()` errors when orig isn’t a single string
- `bart_trip()` errors for a station that doesn’t exist”
- `bart_trip()` returns a free, zero-minute trip from DBRK to DBRK

**Bug test from Part 2.** The test “bart_trip() returns a free,
zero-minute trip from DBRK to DBRK” found that `bart_trip("DBRK")`
failed with `HTTP 400 Bad Request`. I experimented this in my browser at
learnt that this is because `dest` defaults to `"DBRK"`, the function
asked BART for a trip from a station to itself, which BART refuses. I
fixed`bart_trip()` to return a trip of 0 minutes, \$0, and 0 transfers
when `orig` equals `dest`, without calling the API.

``` r
devtools::test()
```

    Testing bartcommute
    ✔ | F W  S  OK | Context
    ✔ |          3 | stations                                                            
    ✔ |         18 | trip [3.5s]                                                         

    ══ Results ══════════════════════════════════════════════════════════════════════════
    Duration: 3.9 s

    [ FAIL 0 | WARN 0 | SKIP 0 | PASS 21 ]

``` r
devtools::check()
```

    Duration: 12.2s

    ❯ checking for future file timestamps ... NOTE
      unable to verify current time

    0 errors ✔ | 0 warnings ✔ | 1 note ✖
