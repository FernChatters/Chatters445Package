library(tidyverse)

# Read in the data.  Do some cleaning/verification
Flagstaff_Weather <- read.csv('data-raw/Pulliam_Airport_Weather_Station.csv') %>%
  select(c("DATE", "PRCP", "SNOW", "TMAX")) %>%
  drop_na() %>%
  mutate(DATE = lubridate::ymd(Flagstaff_Weather$DATE)) %>%
  filter(DATE >= ymd("2015-01-01") & DATE <= ymd("2019-12-31"))

# Save the data frame to the data/ directory as Flagstaff_Weather.rda
usethis::use_data(Flagstaff_Weather, overwrite = TRUE)
