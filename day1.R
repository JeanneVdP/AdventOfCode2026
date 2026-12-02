if(!require("dplyr")) {
  install.packages("dplyr")
}


library(dplyr)

inputDay1 <- tibble(ids = read.delim("inputDay1.txt"))
colnames(inputDay1) <- "ids"

productMostCommonIds <- inputDay1 %>%
  count(ids, sort = TRUE) %>%
  slice(1:3) %>%
  pull(ids) %>%
  prod()

productMostCommonIds

productLeastCommonIds <- inputDay1 %>%
  count(ids, sort = TRUE) %>%
  arrange(n) %>%
  slice(1:3) %>%
  pull(ids) %>%
  prod()

productLeastCommonIds