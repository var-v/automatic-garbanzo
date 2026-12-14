library(tidyverse)

# Purpose: estimate how last week's patrol relates to this week's crime.
# Input: the block-week panel. Output: a fitted fixest model.
fit_main <- function(panel) {
  fixest::feols(crime ~ patrol_lag1 | block + week, data = panel, cluster = ~block)
}

# Purpose: placebo test, using next week's patrol in place of last week's.
# Input: the block-week panel. Output: a fitted fixest model.
fit_placebo <- function(panel) {
  fixest::feols(crime ~ patrol_lead1 | block + week, data = panel, cluster = ~block)
}

# Purpose: estimate the patrol effect separately for each year.
# Input: the block-week panel with a year column. Output: a fitted fixest model.
fit_by_year <- function(panel) {
  fixest::feols(crime ~ i(year, patrol_lag1) | block + week, data = panel, cluster = ~block)
}

# Purpose: put a model's estimates in a table.
# Input: a fitted fixest model.
# Output: a data frame of term, estimate, low and high (95% interval).
summarize_model <- function(model) {
  estimates <- coef(model)
  intervals <- confint(model)
  data.frame(
    term      = names(estimates),
    estimate  = estimates,
    low       = intervals[, 1],
    high      = intervals[, 2],
    row.names = NULL
  )
}