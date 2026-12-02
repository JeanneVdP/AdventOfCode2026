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
colnames(distanceMatrix) <- c("r", "o", "y", "g", "b", "v")

calculatedDistances <- 0

amountOfCheckpoints <- nchar(inputDay2[1])
for (checkpointPosition in 1:amountOfCheckpoints) {
  currentCheckpoint <- substr(inputDay2, checkpointPosition, checkpointPosition)
  
  nextPosition <- checkpointPosition + 1
  nextCheckpoint <- substr(inputDay2, nextPosition, nextPosition)
  
  if (nextPosition > amountOfCheckpoints){
    break
  }
  
  distanceToTravel <- distanceMatrix[nextCheckpoint, currentCheckpoint]
  calculatedDistances <- calculatedDistances + distanceToTravel
}

calculatedDistances


##########
# part 2 #
##########

#TODO: later met input doen
testOfElves <- paste("r", "roygbvroygbvroygbv", sep = "")

str_rank(testOfElves)

# welk sorteeralgoritme nabouwen? volgordelijk
# 1) grootste afstand van r: gebruik which.max op row distanceMatrix[ , "r"] (jammer dat je hier niet de rownames bij hebt)
# 2) herarrangeren zo lang er nog iets is met de grooste afstand 6
# 3) als r op is, zoek in matrix naar volgende grootste afstand: r -> v
# 4) zoek dan naar volgende grooste afstand: v -> v 

