The gold standard for **incident cancer diagnoses** - more complete and precise
for cancer than LPR diagnoses. Running since 1943, which makes it one of the
longest continuous cancer registries anywhere. Use it for cancer as an outcome
or an exclusion.

::: {.callout-warning}
**It is not a DST register.** The Cancer Register is held by
Sundhedsdatastyrelsen and does not appear in DST's register list at all: a
project reaches it through Forskerservice, on a separate application. The person
key is `k_cprnr`, not `pnr`, so rename before joining.

**One row per tumour, not per person.** Somebody with two primary cancers has
two rows, distinguished by `k_tumornr`. Deduplicating on the person alone
collapses second primaries and undercounts incidence.
:::
