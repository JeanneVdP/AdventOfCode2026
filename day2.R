if(!require("stringr")) {
  install.packages("stringr")
}

library(stringr)

##########
# part 1 #
##########

inputDay2 <- readLines("inputDay2.txt")
inputDay2 <- paste("r", inputDay2, sep = "")

#The waypoints appear in a repeating pattern of six colors: red (r), orange (o), yellow (y), green (g), blue (b), and violet (v). 
distancesFromR <- c("r" = 6, "o" = 1, "y" = 2, "g" = 3, "b" = 4, "v" = 5)
distancesFromO <- c("r" = 5, "o" = 6, "y" = 1, "g" = 2, "b" = 3, "v" = 4)
distancesFromY <- c("r" = 4, "o" = 5, "y" = 6, "g" = 1, "b" = 2, "v" = 3)
distancesFromG <- c("r" = 3, "o" = 4, "y" = 5, "g" = 6, "b" = 1, "v" = 2)
distancesFromB <- c("r" = 2, "o" = 3, "y" = 4, "g" = 5, "b" = 6, "v" = 1)
distancesFromV <- c("r" = 1, "o" = 2, "y" = 3, "g" = 4, "b" = 5, "v" = 6)

distanceMatrix <- data.frame(distancesFromR, distancesFromO, distancesFromY, distancesFromG, distancesFromB, distancesFromV)
colourLetters <- c("r", "o", "y", "g", "b", "v")
colnames(distanceMatrix) <- colourLetters

calculateTotalDistance <- function(x) {
  
  amountOfCheckpoints <- nchar(x)
  calculatedDistances <- 0
  
  for (checkpointPosition in 1:amountOfCheckpoints) {
    currentCheckpoint <- substr(x, checkpointPosition, checkpointPosition)
    
    nextPosition <- checkpointPosition + 1
    nextCheckpoint <- substr(x, nextPosition, nextPosition)
    
    if (nextPosition > amountOfCheckpoints){
      break
    }
    
    distanceToTravel <- distanceMatrix[nextCheckpoint, currentCheckpoint]
    calculatedDistances <- calculatedDistances + distanceToTravel
  }
  
  return(calculatedDistances)
}

calculateTotalDistance(inputDay2[1])


##########
# part 2 #
##########

# dit kan ongetwijfeld simpeler allemaal (waarschijnlijk iets met match + order)
orderOfElvesTest <- as.vector(str_split_fixed(inputDay2, pattern = "", n = nchar(inputDay2)))

nUniqueColours <- length(colourLetters)
colourOrderToSortWith <- distanceMatrix[, "r" ] # take Red as starting point

for (i in 1:nUniqueColours) {
  
  orderOfElvesTest <- gsub(colourLetters[i], colourOrderToSortWith[i], orderOfElvesTest)
}

orderOfElvesTest <- sort(orderOfElvesTest, decreasing = TRUE)

for (i in 1:length(colourLetters)) {
  orderOfElvesTest <- gsub(i, row.names(distanceMatrix)[i], orderOfElvesTest) # dit werkt wel, maar gebruikt eigenlijk niet de juiste letters
}

orderOfElvesTest <- paste(orderOfElvesTest, collapse="")
calculateTotalDistance(orderOfElvesTest)
