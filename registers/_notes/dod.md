**Døde i Danmark.** One row per deceased person, covering **1970-2025** and still
updated ([DST register
overview](https://www.dst.dk/extranet/forskningvariabellister/Oversigt%20over%20registre.html),
last reference date 31 December 2025). This is the register you use to censor at
death. It is a short one.

<details>
<summary>DOD may not be in parquet on your project</summary>

DOD is sometimes delivered only as
a raw SAS file, in which case `read_register("dod")` will not find it and you
read it with `haven::read_sas()` instead. Ask your data manager for the path. And
check the span of your own delivery, which is the years your project ordered
rather than everything DST holds:

```r
dod %>% summarise(min(doddato), max(doddato)) %>% collect()
```

</details>

<details>
<summary>Do you ever need both DOD and DODSAARS?</summary>

Only if your own DOD delivery does not reach back far enough for your study
period. Then stack them, renaming so the date columns
match, and note that the two registers overlap for 1970-2001 - so without the
`distinct()` every early death is counted twice:

```r
# bind_rows() needs tables in R
deaths <- bind_rows(
  dod %>% select(pnr, death_date = doddato) %>% collect(),
  dodsaars %>% select(pnr, death_date = d_dodsdto) %>% collect()
) %>%
  mutate(death_date = as.Date(death_date)) %>%
  # keeps the DOD row, since it comes first
  distinct(pnr, .keep_all = TRUE)
```

</details>
