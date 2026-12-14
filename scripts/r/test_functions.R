# Tests for the functions in scripts/r/.
# Run from the project root: Rscript scripts/r/test_functions.R
# Uses small made-up data, never the raw files.

library(testthat)
library(tidyverse)

source("scripts/r/clean.R")
source("scripts/r/aggregate.R")
source("scripts/r/analyze.R")

test_that("to_week returns the Monday of each week", {
  dates <- as_date(c("2024-02-26", "2024-02-28", "2024-03-03"))
  expect_equal(to_week(dates), as_date(c("2024-02-26", "2024-02-26", "2024-02-26")))
})

test_that("clean_block writes the same block the same way", {
  addresses <- c("2100 Shattuck Ave, Berkeley", " 2100  SHATTUCK AVE ")
  expect_equal(clean_block(addresses), c("2100 SHATTUCK AVE", "2100 SHATTUCK AVE"))
})

test_that("clean_calls keeps officer-initiated security checks outside headquarters", {
  calls_raw <- tibble(
    Source          = c("Officer Initiated", "Telephone", "Officer Initiated", "Officer Initiated"),
    `Call Type`     = c("CFS SEC CHECK", "CFS SEC CHECK", "CFS TRAFFIC", "CFS SEC CHECK"),
    CreateDatetime  = as_datetime(rep("2024-03-01 20:00:00", 4), tz = "UTC"),
    `Block Address` = c("2400 Telegraph Ave", "2400 Telegraph Ave",
                        "2400 Telegraph Ave", "2100 Martin Luther King Jr Way")
  )
  result <- clean_calls(calls_raw)
  expect_equal(nrow(result), 1)
  expect_equal(result$block, "2400 TELEGRAPH AVE")
  expect_equal(result$week, as_date("2024-02-26"))
})

test_that("clean_cases keeps one row per case of the selected types", {
  cases_raw <- tibble(
    `Case Number`       = c("A", "A", "B", "C"),
    `Occurred Datetime` = as_datetime(rep("2024-03-01 12:00:00", 4), tz = "UTC"),
    `Incident Type`     = c("Robbery", "Robbery", "Robbery", "Vandalism"),
    `Block Address`     = c("2400 Telegraph Ave", "2400 Telegraph Ave", NA, "2400 Telegraph Ave")
  )
  result <- clean_cases(cases_raw)
  expect_equal(result$case_number, "A")
})

test_that("count_by_block_week has one row per block and week, with zeros filled in", {
  calls <- tibble(block = c("A", "A", "B"),
                  week  = as_date(c("2024-02-26", "2024-02-26", "2024-03-04")))
  cases <- tibble(block = "B", week = as_date("2024-02-26"))
  panel <- count_by_block_week(calls, cases)

  expect_equal(nrow(panel), 4)
  expect_equal(sum(panel$patrol), nrow(calls))
  expect_equal(sum(panel$crime), nrow(cases))
  expect_equal(panel$patrol[panel$block == "A" & panel$week == as_date("2024-02-26")], 2)
})

test_that("add_patrol_lags shifts patrol within each block only", {
  panel <- tibble(block  = c("A", "A", "B", "B"),
                  week   = as_date(c("2024-02-26", "2024-03-04", "2024-02-26", "2024-03-04")),
                  patrol = c(1, 2, 3, 4))
  result <- add_patrol_lags(panel)
  expect_equal(result$patrol_lag1, c(NA, 1, NA, 3))
  expect_equal(result$patrol_lead1, c(2, NA, 4, NA))
})

test_that("summarize_model returns estimates inside their intervals", {
  model <- lm(mpg ~ wt, data = mtcars)
  result <- summarize_model(model)
  expect_equal(names(result), c("term", "estimate", "low", "high"))
  expect_equal(nrow(result), 2)
  expect_true(all(result$low < result$estimate & result$estimate < result$high))
})
