# descriptive-tables.qmd groups the NMI score (0, 1 to 2, 3 or more). fiktive
# rarely gives anyone an NMI condition, so nearly every score is 0 and the
# higher groups hold one person or none. For this page only, the analysis
# dataset gets a spread of scores like a real cohort's; the .after.R file puts
# the original back, so the pages after this one read the same data as before.
library(dplyr)
set.seed(1)
file.copy("path/to/analysis.rds", "path/to/analysis.rds.orig", overwrite = TRUE)
readRDS("path/to/analysis.rds") %>%
  mutate(nmi = coalesce(nmi, 0) + sample(0:4, n(), replace = TRUE,
                                         prob = c(0.5, 0.2, 0.12, 0.1, 0.08))) %>%
  saveRDS("path/to/analysis.rds")
