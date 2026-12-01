library(dplyr)

idsContainers <- c(57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76)

productMostCommonIds <- tibble(idsContainers) %>%
  count(idsContainers, sort = TRUE) %>%
  slice(1:3) %>%
  pull(idsContainers) %>%
  prod()

productMostCommonIds