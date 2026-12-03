The "a" in `lpr_a_diagnose` does **not** mean A-type diagnoses. DST describes
the LPR_A tables, which replaced the LPR_F tables in June 2025, as an "LPR
analyse model" ([Nyt om grunddata, 2nd quarter
2025](https://www.dst.dk/da/TilSalg/data-til-forskning/nyt-og-meddelelser/2025/nyt-om-grunddata-2-kvartal-2025)).
The table contains all types: A (main) and B (secondary), plus add-on codes (G,
grundmorbus, is LPR2 only), so you still need to filter on `diag_kode_type`.

Standard filter for `senere_afkraeftet`:

```r {.fragment}
filter(is.na(senere_afkraeftet) | senere_afkraeftet != "Ja")
```

Filter `lprindberetningssystem` on both LPR3 tables before you join them: see [LPR_A_KONTAKT](lpr_a_kontakt.qmd).
