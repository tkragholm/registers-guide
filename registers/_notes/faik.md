Household-equivalised disposable income per year. Link: join BEF (`pnr`,
`familie_id`, `year`) with FAIK (`familie_id`, `year`).

::: {.callout-warning}
**The structure can differ from DST's documentation.** DST documents FAIK
with no `pnr`, but in at least one delivery FAIK from **2022 onward** also
carries `pnr`, and the family's row is repeated once per family member
instead of appearing once. Joining on `familie_id` alone then multiplies your
rows silently. Check your own delivery before you rely on the join - how, and
what to do about it, is in [Socioeconomic
variables](../socioeconomic-variables.qmd#faik-income).
:::

SEPLINE classifies income as a 3-year mean against quintile cutpoints from the
whole population with the same sex and 5-year age group, per year: Low, Medium
or High. The recipe is in [Socioeconomic
variables](../socioeconomic-variables.qmd#faik-income).

See [UDDA](udda.qmd) for how UDDA, FAIK and AKM are used together to measure socioeconomic position.
