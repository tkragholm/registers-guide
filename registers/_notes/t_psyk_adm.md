Psychiatric contacts before March 2019 are in **separate registers** from
somatic LPR2. From February or March 2019, depending on the region, LPR3 (the
patient register from 2019) covers both in one table.

[]{#psyk-before-1995}

<details>
<summary>Before 1995: inpatients only, and ICD-8</summary>

The Danish Psychiatric Central Register is electronic from 1969, but covers only
**inpatients** until 1995 (outpatient visits were added from 1995), and
diagnoses before 1994 are coded in **ICD-8** (numeric codes, e.g. 290-315, where
290 covers dementia) - not ICD-10 F-codes. These older data are normally not part
of the standard extract and are requested separately, via
[Rigsarkivet](https://www.rigsarkivet.dk/vejledning/det-psykiatriske-centralregister-1969-1997/)
or [NCRR, Aarhus
University](https://ncrr.au.dk/danish-registers/the-danish-psychiatric-central-research-register).
If your study covers that period, you have to map ICD-8 to your F-code groups
yourself.

</details>

::: {.callout-important}
**If you forget to query the psychiatric registers** for the period 1995--2019,
you miss all dementia diagnoses (F00--F03) recorded at geriatric psychiatry
outpatient clinics and memory clinics. Those patients will appear dementia-free
and remain in the cohort as false negatives.
:::

**The key and person columns may be renamed in your delivery.** DST's variable
list gives both psychiatric tables `RECNUM` and `PNR`, the same names the somatic
registers use. Several deliveries hand them over renamed: one has `k_recnum`
and `v_cpr` here, and `v_recnum` in the diagnosis table, so one key ends up with
three names. That is data processing, not the register. Run `colnames()` first,
and rename to `recnum` and `pnr` if yours differ:

```r
# read_register()
library(fastreg)
# %>%, rename_with(), rename(), any_of()
library(dplyr)

psyk_adm <- read_register("t_psyk_adm") %>%
  rename_with(tolower) %>%
  # renames only if your delivery has these names
  rename(any_of(c(pnr = "v_cpr", recnum = "k_recnum")))
```
