The key can be renamed in the diagnosis table too. The psychiatric registers are described under [T_PSYK_ADM](t_psyk_adm.qmd).

```r
library(fastreg)
library(dplyr)

psyk_diag <- read_register("t_psyk_diag") %>%
  rename_with(tolower) %>%
  # renames only if your delivery has this name
  rename(any_of(c(recnum = "v_recnum")))
```
