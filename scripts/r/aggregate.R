library(tidyverse)

# Purpose: count patrol and crime for every block and week.
# Input: the cleaned calls and cases data frames.
# Output: a data frame of block, week, patrol, crime, with one row per block and week.
count_by_block_week <- function(calls, cases) {
  patrol_counts <- count(calls, block, week, name = "patrol")
  crime_counts  <- count(cases, block, week, name = "crime")

  full_join(patrol_counts, crime_counts, by = c("block", "week")) |>
    complete(block, week, fill = list(patrol = 0, crime = 0))
}

# Purpose: add last week's and next week's patrol for each block.
# Input: a data frame of block, week, patrol.
# Output: the same data frame with patrol_lag1 and patrol_lead1 added.
add_patrol_lags <- function(panel) {
  panel |>
    arrange(block, week) |>
    group_by(block) |>
    mutate(patrol_lag1  = lag(patrol),
           patrol_lead1 = lead(patrol)) |>
    ungroup()
}