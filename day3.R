if(!require("stringr")) {
  install.packages("stringr")
}

if(!require("tidyr")) {
  install.packages("tidyr")
}


library(tidyr)
library(stringr)

##########
# part 1 #
##########

testSquare <- as.matrix(rbind("#...#", ".....", ".....", ".....", "#...#"))

which(testSquare[1, ] == "#")



testSquare <- data.frame(
  attr = c("#...#", ".....", ".....", ".....", "#...#")
)


testSquare |>
  separate_wider_delim(type, delim = "_and_", names = c("foo", "bar"))
