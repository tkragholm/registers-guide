::: {.callout-warning}
**`ResultatVaerdi` is polymorphic.** Depending on `ResultatType`, it holds an
SKS code, an integer, a boolean, a decimal, a datetime, or a text string.
`Nyfoedte`'s own resolved columns (`Vaegt_Barn`, `Apgarscore`,
`Tobaksforbrug`'s `RGAB*` half, and more) are all built from rows in these
two tables. Branch on `ResultatType` before parsing `ResultatVaerdi`.
:::
