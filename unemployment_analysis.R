
# Unemployment Rate Analysis in Turkey
# Sample data only. For real data, use read.csv() with TURKSTAT dataset.

library(tidyverse)
library(ggplot2)

# Sample data (unemployment rates by gender and year)
unemployment_data <- tibble::tibble(
  year = rep(2019:2023, each = 2),
  gender = rep(c("Male", "Female"), times = 5),
  unemployment_rate = c(10.1, 13.0, 11.3, 14.7, 9.8, 13.4, 8.9, 12.2, 8.2, 11.5)
)

# Plot: Unemployment rate by gender over years
ggplot(unemployment_data, aes(x = year, y = unemployment_rate, fill = gender)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(
    title = "Unemployment Rate in Turkey by Gender (2019–2023)",
    x = "Year",
    y = "Unemployment Rate (%)",
    fill = "Gender"
  ) +
  theme_minimal()
