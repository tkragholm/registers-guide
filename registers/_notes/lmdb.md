Owned by the Danish Health Data Authority as the Prescription Register:
[Lægemiddelstatistikregisteret →](https://sundhedsdatastyrelsen.dk/data-og-registre/nationale-sundhedsregistre/laegemiddelstatistikregisteret).

One row per dispensed prescription. Covers 1995 onwards: data were also
collected in 1994 but are not made available to researchers. Over-the-counter
medicine and medicine given during a hospital admission are not in it
([Pottegård et al. 2017](https://doi.org/10.1093/ije/dyw213)).

::: {.callout-important}
**Filtering on `atc2` fails silently.** The level columns are shorter than the
full code: `atc2` holds three characters, so `grepl("N02A", atc2)` matches
nothing and returns zero rows without an error. Filter on `atc` and keep the
level columns for grouping. Details, and a check you can run on your own
extract, are in [Medication (ATC)](../medication.qmd#atc-columns).
:::

<details>
<summary>Data quality of `indo` and `doso`</summary>

 `indo` (indication code) is recorded only
when the doctor picks an indication from the drop-down menu in the electronic
prescription; typed as free text, it is not carried over. It is therefore
missing on about 12-18% of prescriptions (more before 1 October 2017) and is
often nonspecific. The dosage field `doso` is effectively empty (recorded for
\~0.06% of prescriptions). See [Medication (ATC)](../medication.qmd) for how to
handle this.

</details>
