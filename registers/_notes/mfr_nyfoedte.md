The current MFR. One row per newborn, live-born or stillborn, in one table
(for 1997-2018 DST delivers two datasets, see [`MFRDFOED`](mfrdfoed.qmd)).
Join `Barn_*` satellite tables via `DW_EK_Nyfoedt`, `Mor_*` satellite tables
via `DW_EK_Foedsel` (see the ten satellite tables below). `Nyfoedte` itself
already carries a curated subset of medical facts (diagnosis, weight, Apgar
score, smoking status) that Sundhedsdatastyrelsen resolves from the
underlying LPR3 contacts.

::: {.callout-important}
**Numeric fields use -1 as "not stated", not `NA`.** `Vaegt_Barn`,
`Laengde_Barn`, `Hovedomfang`, `Abdominalomfang`, `Placentavaegt`, `Paritet`,
`Apgarscore` and `BMI_Mor` (as `-1.0`) all use this sentinel. A mean computed
without recoding it first will be pulled sharply downward. Every stillbirth
also gets `Apgarscore = 0` by definition, not `-1` - filter on
`LevendefoedtDoedfoedt` before summarising Apgar scores.
:::

**Mother's smoking status (`Tobaksforbrug`) uses two SKS code families for
the same nine categories.** `DUT*` before the LPR3 cutover (Feb/March 2019),
`RGAB*` from it onwards - `DUT20` and `RGAB20` mean the same thing. See [the
schema file for
`Tobaksforbrug`](https://github.com/register-guide/registers-guide/blob/main/schema/code-systems/tobaksforbrug.yaml)
for the full mapping (resolved via the `sksr` package,
since Sundhedsdatastyrelsen's own documentation names both prefixes but not
the per-code labels).

<details>
<summary>The ten satellite tables (Barn_*/Mor_* diagnoses, procedures, contacts, course elements, results)</summary>

Same idea as `lpr_a_kontakt`/`lpr_a_diagnose`/`lpr_a_procregistrering`, just
scoped to birth-related contacts and split by child (`Barn_*`) vs mother
(`Mor_*`). Join `Barn_*` tables to `Nyfoedte` via `DW_EK_Nyfoedt`, `Mor_*`
tables via `DW_EK_Foedsel`.

</details>
