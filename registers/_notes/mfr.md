How to use gestational age, birth weight, parity and multiple births in an
analysis is on [Pregnancy and birth variables](../pregnancy-and-birth.qmd).

One row per birth, carrying both mother and child. The mother appears once per
birth, so a mother of three has three rows; the register is keyed on the child
through `cpr_barn`.

::: {.callout-important}
**Three eras, three different data models, not one register with minor
revisions.** 1973-1996 was paper form reports; not an "MFR" table, but not
undocumented either - DST's own **`ftbarn`**/**`ftforael`**/**`ftnaevn`**
("Fertilitet - børn/forælder/Nævner") datasets cover **1973-2025** and
explicitly incorporate MFR content (`ftbarn`'s weight/length columns are
documented as matching MFR, alongside its own `MFR_OPLYSNING` column). These
are demography datasets (parity, birth spacing, fertility-rate denominators),
not a clinical birth-event table - see [FTBARN](ftbarn.qmd). 1997-2018 is the wide DST
table described here (`mfr`), marked closed by DST with **no successor named on
DST's own overview**. The 2019+ register is nonetheless delivered by DST as
grunddata, as `mfr_nyfoedte` plus ten satellite tables ([Nyt om grunddata, 1st
quarter
2025](https://www.dst.dk/da/TilSalg/data-til-forskning/nyt-og-meddelelser/2025/nyt-om-grunddata-1-kvartal-2025),
in Danish). Nineteen of `mfr`'s own columns are flags backed by their
own separate DST datasets, plus a full stillbirth detail table - see [MFR
marker sub-cuts](#mfr-markers) and [`MFRDFOED`](mfrdfoed.qmd). From 2019
onwards the register was fully restructured into
a main table (`Nyfoedte`) plus ten LPR3-style satellite tables per mother
and child (`Barn_Forloeb`/`Kontakter`/`Diagnoser`/`Procedurer`/`Resultater`
and the same five `Mor_*` tables) - see [`mfr_nyfoedte`](mfr_nyfoedte.qmd).

The 2019+ population also differs from the two older eras: 1973-2018
required the **mother** to have a Danish CPR-number, 2019+ does not ([Danish Health Data Authority (SDS),
documentation from 2019](https://sundhedsdatastyrelsen.dk/Media/638650989728109987/Dokumentation_Foedselsregisteret_2019_og_frem.xlsx), sheet "Register"). A study spanning this
boundary is comparing two different populations, not only two table shapes.
:::

`gestationsalder_dage` is in **days**, not weeks. `paritet` counts this birth
and the earlier completed pregnancies, stillbirths included, so 1 is a first
birth. It is not the same as the number of children currently alive. See
[Pregnancy and birth](../pregnancy-and-birth.qmd#parity).

### MFR marker sub-cuts - the detail behind the flags {#mfr-markers}

Nineteen of `mfr`'s own `MARKOER_*` columns are flags only - the actual
SKS-coded finding behind each one is published as its own separate DST
dataset, joined back to `mfr` via `FK_MFR`. Confirmed against DST's full
531-register order list (Bestillingsliste.xlsx) on 2026-09-12, the same
"home births" relationship [`MFRHJMFO`](mfrhjmfo.qmd) already has to `mfr`.

**DST publishes no labels or value definitions for any column in any of
these 19 datasets.** Two carry a genuine extra measurement alongside the
SKS code (`MFRBLODM`'s measured blood-loss amount, `MFRNVLAN`'s pH/base
excess); the rest are three columns wide: the SKS code, its type, and the
foreign key back to `mfr`.

<details>
<summary>All 19 marker sub-cuts</summary>

::: {.ref-table}

| Dataset | Backs `mfr`'s flag | What it holds | Coverage |
| --- | --- | --- | --- |
| `MFRACCRE` | `markoer_accreta` | Placenta accreta | 1997-2018 |
| `MFRAKMPL` | `markoer_andre_foedselskomplikati` | Other birth complications | 1997-2018 |
| `MFRANAES` | `markoer_anaestesi_til_operation` | Anaesthesia for an operation | 2000-2018 |
| `MFRBLODM` | `markoer_post_partum_bloedning` | Postpartum blood loss, with the measured amount | 2009-2018 |
| `MFRBRIST` | `markoer_perineal_bristning` | Perineal tears | 1997-2018 |
| `MFRCARDI` | `markoer_cardiomyopati` | Cardiomyopathy | 1997-2018 |
| `MFRGKMPL` | `markoer_graviditetskomplikatio` | Pregnancy complications | 1997-2018 |
| `MFRHAEMO` | `markoer_haemoperitoneum` | Haemoperitoneum | 1997-2018 |
| `MFRIGANG` | `markoer_igangsaettelse` | Labour induction | 1997-2018 |
| `MFRINFEK` | `markoer_infektioner` | Infections | 1997-2018 |
| `MFRKJSNT` | `markoer_kejsersnit` | Caesarean section | 1997-2018 |
| `MFRMEDSG` | `markoer_medicinske_sygdomme` | Medical conditions | 1997-2018 |
| `MFRMISDA` | `markoer_b_misdannelse` | Congenital malformation | 1997-2018 |
| `MFRNVLAN` | `markoer_navlesnorsblod_analyse` | Umbilical cord blood analysis, with pH/base excess | 2003-2018 |
| `MFRRUPTU` | `markoer_ruptur` | Rupture (e.g. uterine) | 1997-2018 |
| `MFRSMLIN` | `markoer_smertelindring` | Pain relief | 1999-2018 |
| `MFRULTRA` | `markoer_ultralyd` | Ultrasound | 1999-2018 |
| `MFRVESTM` | `markoer_vestimulation` | Labour stimulation (oxytocin) | 1999-2018 |
| `MFRYVEND` | `markoer_ydre_vending` | External cephalic version | 1997-2018 |

:::

Every row joins to `mfr` via `FK_MFR`. Full column-by-column detail for each
is in [the schema](https://github.com/register-guide/registers-guide/tree/main/schema/registers)
(`mfraccre.yaml` and so on) and searchable on
[Find a variable](../find-a-variable.qmd); it is not repeated here as 19
near-identical three-column tables.

</details>
