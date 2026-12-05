##########
# part 1 #
##########

rm(list = ls())
set.seed(10)

testinput <- list("rgbrgbrgbr", #3 (replace 0) --> 
                  "?rv", #2 (replace 0)
                  "o??v???y",  #5 (replace 2 -> 3 + 2)
                  "??bg?v??", #4 (replace 1 -> 3 + 1)
                  "??b?????", #1 (replace 0 -> 1)
                  "???", #1 (replace 1)
                  "?o", #1
                  "v?")  #1

testinput_separate_chars <- sapply(testinput, strsplit, split = "")

rainbow_letters <- c("r", "o", "y", "g", "b", "v")

restored_barcodes_list <- list()

# work in progress
for (i in 1:length(testinput_separate_chars)) {
  
  
  barcode <- testinput_separate_chars[[i]]
  
  if (all(barcode != "?")) {
    restored_barcodes_list <- append(restored_barcodes_list, unique(testinput_separate_chars[[i]]))
    next
    #return(length(unique(testinput_separate_chars[[i]])))
  }
  
  if (all(barcode == "?")) {
    restored_barcodes_list <- append(restored_barcodes_list, sample(rainbow_letters, size = 1))
    next
  }
  
  letter_index <- which(testinput_separate_chars[[i]] %in% letters)
  n_letters <- length(letter_index)
  
  restored_barcode <- vector()
  
  for (j in 1:n_letters) {
    
    #browser()
    current_letter <- barcode[letter_index[j]]
    restored_barcode <- c(restored_barcode, current_letter)
    
    if (j == n_letters) {
      break
    }
    
    next_character <- barcode[j + 1]
    if (next_character == "?") {
      restored_barcode <- c(restored_barcode, sample(rainbow_letters, size = 1))
    }
    
    restored_barcodes_list <- append(restored_barcodes_list, restored_barcode)
  }
  
}