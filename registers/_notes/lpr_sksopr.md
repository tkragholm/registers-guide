SKS (Sundhedsvæsenets Klassifikations System - the Danish Health Classification
System) is the Danish classification system for operations and procedures; the
operation codes are based on the Nordic NOMESCO Classification of Surgical
Procedures (NCSP). Bariatric surgery has e.g. codes `KJDF10` (gastric bypass) and
`KJDF40` (sleeve gastrectomy). Look
up codes in the [SKS browser →](https://medinfo.dk/sks/brows.php) (in Danish).

SKS codes are split across two registers depending on period. For full coverage
both must be queried and the results bound together.

Neither procedure table holds `pnr`. It is fetched by joining to `lpr_adm`
(LPR2) or `lpr_a_kontakt` (LPR3).

```r
library(fastreg)
library(dplyr)

lpr_sksopr <- read_register("lpr_sksopr") %>%
  rename_with(tolower)
```
