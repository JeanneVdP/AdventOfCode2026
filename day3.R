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

forestInput <- as.matrix(read.delim("inputDay3.txt"))

# liever dit hebben:
testInput <- rbind("#...#",".....",".....",".....","#...#")
testMatrix <- matrix(unlist(apply(testInput, 1, strsplit, split="")), ncol = 5, byrow = TRUE)
#which(testMatrix[,1] == "#") # nog een test (dit werkt)

whichTrees <- which(testMatrix == "#", arr.ind = TRUE)
# we moeten voor elk gegeven paar x & y kijken of die ook 


amountOfSquares <- 0

locationsTreesColumns <- vector()
locationsTreesRows <- vector()

for (i in 1:ncol(testMatrix)) {
  locationsTreesColumns <- c(locationsTreesColumns, which(testMatrix[, i] == "#"))
  locationsTreesRows <- c(locationsTreesRows, which(testMatrix[i, ] == "#"))
  #....
  #... TODO
}

