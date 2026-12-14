library(tidyverse)

# The weeks where all three datasets have records
start_date <- as_date("2021-02-22")   # use of force records begin this week
end_date   <- as_date("2026-12-06")   # last day of the last full week

# The police station, where patrol and case reports are not neighborhood activity
hq_block <- "2100 MARTIN LUTHER KING JR WAY"

# Theft, burglary, robbery and assault cases
crime_types <- c(
  "Theft Misdemeanor (Under $950)", "Theft Felony (over $950)",
  "Theft from Auto", "Theft from Person", "Vehicle Stolen",
  "Burglary Auto", "Burglary Residential", "Burglary Commercial",
  "Robbery", "Assault/Battery Misdemeanor", "Assault/Battery Felony"
)

# Purpose: find the Monday that starts each date's week.
# Input: a Date vector. Output: a Date vector.
to_week <- function(date) {
  floor_date(date, "week", week_start = 1)
}

# Purpose: write addresses the same way in every dataset.
# Input: a character vector. Output: a character vector.
clean_block <- function(address) {
  address |> str_to_upper() |> str_remove(", BERKELEY$") |> str_squish()
}

# Purpose: patrol = security checks officers started, outside headquarters.
# Input: the raw calls data frame. Output: a data frame of date, week, block.
clean_calls <- function(calls_raw) {
  calls_raw |>
    filter(Source %in% c("Officer Initiated", "On View"),
           str_starts(`Call Type`, "CFS SEC")) |>
    mutate(date  = as_date(with_tz(CreateDatetime, "America/Los_Angeles")),
           week  = to_week(date),
           block = clean_block(`Block Address`)) |>
    filter(date >= start_date, date <= end_date, block != hq_block) |>
    select(date, week, block)
}

# Purpose: crime = selected case types, one row per case, outside headquarters.
# Input: the raw cases data frame. Output: a data frame of case_number, date, week, block.
clean_cases <- function(cases_raw) {
  cases_raw |>
    mutate(date  = as_date(`Occurred Datetime`),
           week  = to_week(date),
           block = clean_block(`Block Address`)) |>
    filter(date >= start_date, date <= end_date,
           `Incident Type` %in% crime_types,
           !is.na(block), block != hq_block) |>
    distinct(`Case Number`, .keep_all = TRUE) |>
    select(case_number = `Case Number`, date, week, block)
}

# Purpose: use of force = one row per incident.
# Input: the raw use of force data frame. Output: a data frame of incident_number, date, week.
clean_force <- function(useofforce_raw) {
  useofforce_raw |>
    mutate(date = as_date(OccurredDate),
           week = to_week(date)) |>
    filter(date >= start_date, date <= end_date) |>
    distinct(`Incident Number`, .keep_all = TRUE) |>
    select(incident_number = `Incident Number`, date, week)
}