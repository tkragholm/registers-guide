<!-- Generated from schema/registers/lpr_a_forloeb.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_FORLOEB on one page](registers/lpr_a_forloeb.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | Course identifier | character | join key |
| **`PNR`** | Personal identification number | character | join key |

<details>
<summary>All other columns (33)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `DW_EK_BORGER` | Citizen identifier | character | code |
| `CPRTJEK` | CPR check code | character | code |
| `CPRTYPE` | CPR type code | character | code |
| `DW_EK_FORLOEB_FORRIGE` | Previous course identifier | character | code |
| `DW_EK_HELBREDSFORLOEB` | Health course identifier | character | code |
| `HELBREDSFORL_STARTTIDSPUNKT` | Health course start | date | date |
| `HELBREDSFORL_SLUTTIDSPUNKT` | Health course end | date | date |
| `FORL_STARTTIDSPUNKT` | Course start | date | date |
| `FORL_SLUTTIDSPUNKT` | Course end | date | date |
| `FORL_INDB_TIDSPUNKT` | Course reporting time | date | date |
| `FORL_LABEL` | Course label code | character | code |
| `FORL_LABEL_TEKST` | Course label, text | character | derived |
| `FORL_REF_TYPE` | Course reference type code | character | code |
| `FORL_REF_TYPE_TEKST` | Course reference type, text | character | derived |
| `FORL_AFSLUT_MAADE` | Course end method code | character | code |
| `FORL_AFSLUT_MAADE_TEKST` | Course end method, text | character | derived |
| `FORL_HENV_TIDSPUNKT` | Referral time | date | date |
| `FORL_HENV_MAADE` | Referral method code | character | code |
| `FORL_HENV_MAADE_TEKST` | Referral method, text | character | derived |
| `FORL_HENV_AARSAG` | Referral reason (diagnosis) code | character | code |
| `FORL_HENV_AARSAG_TEKST` | Referral reason, text | character | derived |
| `FORL_HENV_INSTANS` | Referring authority code | character | code |
| `FORL_FRITVALG` | Free hospital choice indicator | character | code |
| `FORL_FRITVALG_TEKST` | Free hospital choice, text | character | derived |
| `FORL_ANS` | Responsible unit code | character | code |
| `FORL_ANS_INST` | Responsible institution code | character | code |
| `FORL_INST_EJERTYPE` | Responsible institution owner type | character | code |
| `FORL_ANS_GEO_REG` | Responsible region code (geographic) | character | code |
| `FORL_ANS_GEO_REG_TEKST` | Responsible region, text | character | derived |
| `FORL_ANS_ORG_REG` | Responsible region code (organisational) | character | code |
| `FORL_ANS_ORG_REG_TEKST` | Responsible region, text | character | derived |
| `FORL_LPR_ENTITY_ID` | LPR entity ID | character | code |
| `LPRINDBERETNINGSSYSTEM` | Reporting system | character | code |

- **`DW_EK_BORGER`:** A citizen data-warehouse key alongside the plain PNR - LPR3's own internal identifier.
- **`DW_EK_FORLOEB_FORRIGE`:** The previous course element in a chain, by the variable name (forrige = previous) - lets course elements be linked into one longer episode.
- **`DW_EK_HELBREDSFORLOEB`:** A higher-level 'health course' grouping above the individual course element (helbredsforloeb = health course), with its own start/end below.
- **`FORL_INDB_TIDSPUNKT`:** Reporting (indberetning) timestamp, distinct from the course element's own start/end.
- **`FORL_LABEL`:** SKS course-element label, the general-population equivalent of mfr_barn_forloeb.yaml's ForloebLabel.
- **`FORL_REF_TYPE`:** How the course element was referenced, the general-population equivalent of mfr_barn_forloeb.yaml's ForloebReferenceMaade.
- **`FORL_AFSLUT_MAADE`:** How the course element ended, the general-population equivalent of mfr_barn_forloeb.yaml's AfslutningsMaade.
- **`FORL_HENV_TIDSPUNKT`:** Referral (henvisning) timestamp.
- **`FORL_HENV_MAADE`:** Referral method, the general-population equivalent of mfr_barn_forloeb.yaml's HenvisningMaade.
- **`FORL_HENV_AARSAG`:** Referral diagnosis (aarsag = reason), the general-population equivalent of mfr_barn_forloeb.yaml's HenvisningsDiagnose.
- **`FORL_HENV_INSTANS`:** The referring authority/instance (instans), by the variable name.
- **`FORL_FRITVALG`:** Free-hospital-choice (frit sygehusvalg) indicator, by the variable name. LPR2 had its own dedicated table for the same concept, LPR_FRITVALG, covering only 2004-2008 (extended free choice, treatment at a private hospital under the waiting-time guarantee) - not modelled as a separate register here. A study spanning both eras needs to check whether the underlying scheme/eligibility rules were the same across the gap between 2008 and this column's own coverage, not just whether a similarly-named column exists on both sides.
- **`FORL_ANS`:** Responsible (ansvarlig) unit code, the general-population equivalent of mfr_barn_forloeb.yaml's AnsvarligInstitution_Kode.
- **`FORL_INST_EJERTYPE`:** Owner type (ejertype) of the responsible institution - public/private, the general-population equivalent of mfr_barn_forloeb.yaml's SOR_EjerEnhedsType.
- **`FORL_ANS_GEO_REG`:** Not confirmed to share DST's own `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode for the same caution on an analogous column.

</details>

*No published source gives a data type for 35 of these 35 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR`.

**Joins to other registers:**

- `PNR` joins to **BEF** (many-to-one).
- `DW_EK_FORLOEB` joins to **LPR_A_KONTAKT** (one-to-many).

<details>
<summary>Value sets for the coded columns (2)</summary>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

<details class="rg-sys">
<summary><code>lprindberetningssystem</code> Reporting system (LPR_A lprindberetningssystem), 4 codes</summary>

::: {.rg-values}

`LPR3`
:   \ 

`MiniPAS`
:   \ 

`LPR2`
:   \ 

`LPR1`
:   \ 

:::

</details>

- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
