# export.qmd: df is the table you are about to export, and small_cells() is
# the function from Descriptive tables, which the page tells the reader to copy.
library(dplyr)
library(tidyr)
df <- readRDS("path/to/analysis.rds")
run_block_containing("small_cells <- function", page = "descriptive-tables.qmd")
