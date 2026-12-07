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

width_grid <- ncol(testMatrix)

for (i in 1:width_grid) {
  locationsTreesColumns <- c(locationsTreesColumns, which(testMatrix[, i] == "#"))
  locationsTreesRows <- c(locationsTreesRows, which(testMatrix[i, ] == "#"))
  #....
  #... TODO
  
  amount_of_x_coordinates <- length(locationsTreesRows)
  
  for (x in 1:amount_of_x_coordinates) {
    if (x == amount_of_x_coordinates) break
    
    current_x_coordinate <- locationsTreesRows[x]
    next_x_coordinate <- locationsTreesRows[x + 1]
    
    distance_x <- next_coordinate - current_coordinate
    
    y_coordinate_1 <- testMatrix[] # rij i + distance_x, col current_x_coordinate
    y_coordinate_2 <- testMatrix[] # rij i + distance_x, col next_x_coordinate
    
    if (y_coordinate_1 == "#" && y_coordinate_2 == "#"){
      # dan ben je een vierkant
    }
  }
}

