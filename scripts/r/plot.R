library(tidyverse)

# Purpose: draw a weekly count as points with a smooth trend.
# Input: weekly, a data frame with columns week and n; y_label, a character label.
# Output: a ggplot object.
plot_weekly <- function(weekly, y_label) {
  ggplot(weekly, aes(x = week, y = n)) +
    geom_point(alpha = 0.4, size = 1.5) +
    geom_smooth(method = "loess", span = 0.2, se = FALSE, color = "steelblue", linewidth = 1) +
    labs(x = NULL, y = y_label) +
    theme_minimal(base_size = 13)
}