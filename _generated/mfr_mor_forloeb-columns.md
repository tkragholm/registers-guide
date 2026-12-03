<!-- Generated from schema/registers/mfr_mor_forloeb.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_MOR_FORLOEB on one page](registers/mfr_mor_forloeb.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Foedsel`** | Birth event key | character | join key |

<details>
<summary>All other columns (29)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `ForloebLabel` | Course-element label | character | code |
| `AfslutningsMaade` | How the course element ended | character | code |
| `ForloebReferenceMaade` | How the course element was referenced | character | code |
| `StartDato_Forloeb` | Course-element start date | date | date |
| `StartTidspunkt_Forloeb` | Course-element start time | character | value |
| `SlutDato_Forloeb` | Course-element end date | date | date |
| `SlutTidspunkt_Forloeb` | Course-element end time | character | value |
| `HenvisningMaade` | Referral method | character | code |
| `HenvisningsDiagnose` | Referral diagnosis | character | code |
| `Dato_Henvisning` | Referral date | date | date |
| `Tidspunkt_Henvisning` | Referral time | character | value |
| `AnsvarligRegion_Geo_Kode` | Geographic region of the responsible unit (code) | character | code |
| `AnsvarligRegion_Geo_Tekst` | Geographic region of the responsible unit (text) | character | derived |
| `AnsvarligRegion_Org_Kode` | Organisational region of the responsible unit (code) | character | code |
| `AnsvarligRegion_Org_Tekst` | Organisational region of the responsible unit (text) | character | derived |
| `AnsvarligInstitution_Kode` | Responsible institution (code) | character | code |
| `AnsvarligInstitution_Tekst` | Responsible institution (text) | character | derived |
| `AnsvarligInstitution_KodeType` | Code type of AnsvarligInstitution_Kode | character | code |
| `EnhedensSpecialer` | Specialties of the responsible unit | character | value |
| `SOR_EjerEnhedsType` | SOR owner type (public/private) of the responsible unit | character | code |
| `SOR_EnhedsType` | SOR unit type (clinical/administrative) | character | code |
| `SOR_SundhedsInstitution` | SOR health institution code | character | code |
| `SOR_Enhed` | SOR unit code | character | code |
| `SHAK_Sygehus` | SHAK hospital code (4 characters) | character | code |
| `SHAK_Afdeling` | SHAK department code (6 characters) | character | code |
| `SHAK_Afsnit` | SHAK ward code (7 characters) | character | code |
| `IndberetningsSystem` | Reporting system for the course element | character | code |
| `PrioriteretFoedselsanmeldelse` | Priority birth-record indicator | numeric | code |
| `DW_EK_Forloeb` | LPR course-element key | character | code |

- **`AnsvarligRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`AnsvarligInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice of birth contact, same logic as mfr_barn_forloeb.yaml.

</details>

**Join key:** `DW_EK_Foedsel`.

**Joins to other registers:**

- `DW_EK_Foedsel` joins to **MFR_NYFOEDTE** (many-to-one).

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

**Worth knowing:**

- **`DW_EK_Foedsel`:** Filter mfr_nyfoedte to `Foedsel == 1` before joining this table onward if you want one row per birth: otherwise a twin birth's shared DW_EK_Foedsel matches twice, once per twin.
