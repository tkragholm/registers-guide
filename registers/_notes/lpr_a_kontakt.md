::: {.callout-warning}
**Before you join these two tables: `lpr_a_kontakt`/`lpr_a_diagnose` are not
pure LPR3.** They also hold LPR1 (the oldest format of the National Patient Register), LPR2 and MiniPAS (records from private
hospitals) rows, tagged by `lprindberetningssystem`, going back to around
2017. Filter both tables on
`lprindberetningssystem == "LPR3"` first, or you will double-count contacts
already in `lpr_adm`. See [Understand LPR](../understand-lpr-structure.qmd#lpr-a-format)
for why, and [Extract from LPR](../extract-from-lpr.qmd#lpr3-filter-caveat) for
open problems with that filter.
:::

LPR3 covers **both** somatic and psychiatric contacts in one table. Join:
`lpr_a_kontakt` **LEFT JOIN** `lpr_a_diagnose` **ON** `dw_ek_kontakt`.

Look up the specialty code `kont_ans_hovedspec` in [DST's
specialty/department overview
→](https://www.dst.dk/da/Statistik/dokumentation/Times/moduldata-for-sociale-forhold--sundhedsvaesen--retsvaesen/spec)
(in Danish).
