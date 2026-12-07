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

amount_of_squares <- 0

for (i in 1:width_grid) {
  # locationsTreesColumns <- c(locationsTreesColumns, which(testMatrix[, i] == "#"))
  
  #first try to work row-based
  locationsTreesRows <-  which(testMatrix[i, ] == "#")
  
  amount_of_x_coordinates <- length(locationsTreesRows)
  
  browser()
  if (amount_of_x_coordinates < 2) next
  
  for (x in 1:amount_of_x_coordinates) {
    if (x == amount_of_x_coordinates) break
    
    current_x_coordinate <- locationsTreesRows[x]n
    next_x_coordinate <- locationsTreesRows[x + 1]
    
    distance_x <- next_x_coordinate - current_x_coordinate
    
    #browser()
    #TODO: uitbreiden met nog een geneste loop om elke positie met alle
    #volgende posities te kunnen vergelijken
    y_coordinate_1 <- testMatrix[i + distance_x, current_x_coordinate] # rij i + distance_x, col current_x_coordinate
    y_coordinate_2 <- testMatrix[i + distance_x, next_x_coordinate] # rij i + distance_x, col next_x_coordinate
    
    if (y_coordinate_1 == "#" && y_coordinate_2 == "#"){
      amount_of_squares <- amount_of_squares + 1
    }
  }
}

