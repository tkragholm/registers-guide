# case-definitions.qmd reads a CSV the reader has downloaded from the page, and
# uses the cohort from Build your study population with get_lpr_diagnoses()
# from Extract from LPR. The runner works in _ignore/fiktive-work/.
library(fastreg)
library(dplyr)
file.copy("../../assets/case-definitions/hip-fracture.csv", "path/to/hip-fracture.csv",
          overwrite = TRUE)
run_block_containing("get_lpr_diagnoses <- function", page = "extract-from-lpr.qmd")
