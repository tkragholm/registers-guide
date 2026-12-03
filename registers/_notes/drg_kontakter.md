[]{#healthcare-costs}[]{#drg-lpr3}Costs per person are assembled from DRG-priced hospital contacts, fees in
`sysi`/`sssy` and medication in LMDB. Which DRG (Diagnosis Related Groups) registers DST holds, and how to
read them, is on [Healthcare costs](../healthcare-costs.qmd). The column table for the second
register is on [DRG_SGHFORLOB](drg_sghforlob.qmd).

Contacts are in `DRG_KONTAKTER` and hospital courses in `DRG_SGHFORLOB`, each
with its own price columns. Sum one level only; which one is on [Healthcare
costs](../healthcare-costs.qmd#drg-price-level).
