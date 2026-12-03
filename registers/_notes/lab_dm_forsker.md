[]{#lab-forsker}Laboratory and blood test results: HbA1c, lipids, creatinine. A **very large
register**, so filter with arrow or duckplyr **before**
you `collect()` into R.

::: {.callout-warning}
**It is not a DST register.** This is Laboratoriedatabasens Forskertabel (LAB_F),
held by Sundhedsdatastyrelsen and reached through Forskerservice. It is not in
DST's register list. The exact table name can still differ by project: `lab_forsker`
and `laboratorieproevesvar` are narrower cuts of the same delivery as
`lab_dm_forsker` (fewer columns, some renamed - see the reader notes on the
columns below for the exact differences), not separate registers. In the
clinical epidemiology literature it is usually called RLRR, Register of
Laboratory Results for Research (see e.g. [Arendt et al.
2020](https://doi.org/10.2147/CLEP.S245060), Clinical Epidemiology 12:469-475).
The columns are named in English: `patient_cpr`, `analysiscode`,
`samplingdate`, `value`, `unit`. NPU (Nomenclature for Properties and Units, the code system for laboratory analyses) is the *coding system* used in
`analysiscode`, not a column name.
:::

**Sundhedsdatastyrelsen updated the laboratory delivery on 3 October 2025**
([announcement
→](https://sundhedsdatastyrelsen.dk/data-og-registre/forskerservice/om-forskerservice/nyheder-fra-forskerservice/2025/data_laboratoriedatabasen_031025)):
"Det nye LAB erstatter den tidligere version af LAB." The announcement names
four tables - `laboratorieproevesvar`, `Dimlaboratoriekoder`, `DimNPU` and
`Proevesvar_optaelling` - but never mentions `lab_dm_forsker` by name, and does
not say what happens to projects already using it. The official data
dictionary this page and the schema are built from
([PDF](https://sundhedsdatastyrelsen.dk/Media/638651043236441510/Dokumentation%20af%20Labdatabasens%20Forskertabel.pdf))
is Version 4, dated 1 December 2023 - nearly two years *before* this
announcement - and documents `lab_dm_forsker` only. So `lab_dm_forsker` is not
a new "common data model" superseding the older tables; if anything the
evidence points the other way, with `laboratorieproevesvar` being the one that
just got new companion tables. Whether `lab_dm_forsker` is being retired, and
what `laboratorieproevesvar`'s real columns are after the October 2025 change,
is not resolved here - check the order sheet ("bestillingsark") on
Sundhedsdatastyrelsen's site, or your own delivery, before relying on either
name. If you know more about this, please use the feedback box on this page.

**`value` is text, not a number.** Alongside numeric results it holds a fixed
set of words - `POSITIV`, `NEGATIV`, `IKKE PÅVIST`, `INGEN VÆKST` and the blood
type codes. `as.numeric()` turns every one of them into `NA` without warning,
which drops exactly the samples where something was found.

**Coverage starts in 2008, not the 1990s**, and complete coverage arrives per
laboratory between 2010 and 2016. Only NPU- and DNK-coded results reach the
table, about 95 per cent; results with a laboratory's own local code are absent,
as are patients who declined consent (Sundhedsdatastyrelsen's [documentation of
the research
table](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/Media/638651043236441510/Dokumentation%20af%20Labdatabasens%20Forskertabel.pdf)).
See also [Laboratoriedatabasen
→](https://sundhedsdatastyrelsen.dk/data-og-registre/nationale-sundhedsregistre/laboratoriedatabasen).

**Need data from before 2008?** [Arendt et al.
2020](https://doi.org/10.2147/CLEP.S245060) describes a separate regional
database, LABKA (held by Aarhus University Hospital's Department of Clinical
Epidemiology, not DST or Forskerservice), with coverage back to 1997 in two
regions. It is not documented on this page: neither Arendt et al. 2020 nor
[Grann et al. 2011](https://doi.org/10.2147/CLEP.S17901), the original LABKA
paper, gives literal column names, only prose descriptions of what the
database holds, so there is nothing here to check a real delivery against.
If you have LABKA access, contact the Department of Clinical Epidemiology
directly for the actual variable list.

How to extract a cohort from this table is on [Laboratory
results](../laboratory-results.qmd).
