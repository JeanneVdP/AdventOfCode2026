library(dplyr)

colnames(inputDay1) <- "ids"

productMostCommonIds <- tibble(ids = inputDay1) %>%
  count(ids, sort = TRUE) %>%
  slice(1:3) %>%
  pull(ids) %>%
  prod()

productMostCommonIds