[]{#lpr3-procedures}The LPR3 procedure table. It sits alongside `lpr_a_kontakt` and
`lpr_a_diagnose`, and joins to contacts on `dw_ek_kontakt` exactly like the
diagnosis table does. Column names confirmed against [DST's variable list
→](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_PROCREGISTRERING%20-%20Landspatientregisteret%20%28LPR3%29%20-%20Oplysninger%20om%20procedureregistreringer.html).

**There is no `pnr` here**, as in every LPR procedure table: it identifies
procedures, not people. Join to `lpr_a_kontakt` to get one.

A few rows have no contact to join to, and DST flags them for you in
`flag_proc_uden_kont`. Count them before you drop them.

```r
# read_register()
library(fastreg)
# filter, select, inner_join, mutate, collect
library(dplyr)

proc <- read_register("lpr_a_procregistrering") %>%
  rename_with(tolower) %>%
  # same duplicate filter as the contacts
  filter(lprindberetningssystem == "LPR3") %>%
  # your SKS codes (not %in%: see Extract from LPR)
  semi_join(tibble(proc_kode = MY_CODES), by = "proc_kode", copy = TRUE) %>%
  select(dw_ek_kontakt, proc_starttidspunkt)

surgery <- read_register("lpr_a_kontakt") %>%
  rename_with(tolower) %>%
  filter(lprindberetningssystem == "LPR3") %>%
  select(dw_ek_kontakt, pnr) %>% # pnr lives here
  inner_join(proc, by = "dw_ek_kontakt") %>%
  select(pnr, date_procedure = proc_starttidspunkt) %>%
  # fetch into R first ...
  collect() %>%
  # ... then datetime -> date (see DST pitfall 4)
  mutate(date_procedure = as.Date(date_procedure))
```

### SKS procedures from LPR2 and LPR3 in one table {#combination-across-the-full-period}

<details>
<summary>Code: bind LPR2 and LPR3 procedures into one table with pnr and date</summary>

```r
# With fastreg: read_register("registername") instead of open_dataset("path/to/registername/")

# SKS from LPR2 (1996 to 31 March 2019)
surg_lpr2 <- read_register("lpr_sksopr") %>%
  rename_with(tolower) %>%
  mutate(code = toupper(c_opr)) %>%
  # your codes (not %in%: see Extract from LPR)
  semi_join(tibble(code = SKS_CODES), by = "code", copy = TRUE) %>%
  left_join(
    read_register("lpr_adm") %>%
      rename_with(tolower) %>%
      select(recnum, pnr, d_inddto),
    by = "recnum"
  ) %>%
  select(pnr, surgery_date = d_odto, surgery_code = c_opr) %>%
  collect()

# SKS from LPR3 (2019 and onwards) - join via dw_ek_kontakt
surg_lpr3 <- read_register("lpr_a_procregistrering") %>%
  rename_with(tolower) %>%
  # else 2017-2018 rows double-count surg_lpr2
  filter(lprindberetningssystem == "LPR3") %>%
  mutate(code = toupper(proc_kode)) %>%
  semi_join(tibble(code = SKS_CODES), by = "code", copy = TRUE) %>%
  left_join(
    read_register("lpr_a_kontakt") %>%
      rename_with(tolower) %>%
      filter(lprindberetningssystem == "LPR3") %>%
      select(dw_ek_kontakt, pnr),
    by = "dw_ek_kontakt"
  ) %>%
  select(pnr, surgery_date = proc_starttidspunkt, surgery_code = proc_kode) %>%
  # fetch into R first ...
  collect() %>%
  # ... then datetime -> date (see DST pitfall 4)
  mutate(surgery_date = as.Date(surgery_date))

# Combined
surg_all <- bind_rows(surg_lpr2, surg_lpr3)
```

</details>
