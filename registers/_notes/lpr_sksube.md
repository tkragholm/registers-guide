Examination and treatment codes (ZZ codes) live in `lpr_sksube` (LPR2), separate
from the operation codes in [`lpr_sksopr`](lpr_sksopr.qmd). Join like the other SKS tables,
via `recnum`. The register is shaped exactly like `lpr_sksopr`.

::: {.callout-warning}
**Check that you actually have `c_opr` before planning around this register.**
DST documents it for every year 1999-2019, but at least one delivery contains
only `recnum`, `d_odto` and `year`, which cannot tell one procedure from
another. Run `colnames()` first.
:::
