##########
# part 1 #
##########

testinput <- list("rgbrgbrgbr", #3 (replace 0) --> 
               "?rv", #2 (replace 0)
               "o??v???y",  #5 (replace 2 -> 3 + 2)
               "??bg?v??", #4 (replace 1 -> 3 + 1)
               "??b?????", #1 (replace 0 -> 1)
               "???") #1 (replace 1)

testinput_separate_chars <- sapply(testinput, strsplit, split = "")


# work in progress
for (i in 1:length(testinput_separate_chars) {
  barcode <- testinput_separate_chars[[i]]
  
  if (all(barcode != "?")) {
    return(length(unique(testinput_separate_chars[[i]]))) #unique(foo)
  }
  
  length_barcode <- length(barcode)
  correctedbarcode <- ""
  
  known_letters <- which(barcode != "?")
  
  pattern_barcode <- vector()
  
  
  
}