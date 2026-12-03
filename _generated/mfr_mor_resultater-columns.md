<!-- Generated from schema/registers/mfr_mor_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_MOR_RESULTATER on one page](registers/mfr_mor_resultater.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Foedsel`** | Birth event key | character | join key |
| `ResultatType` | Result type | character | code |

<details>
<summary>All other columns (31)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `ResultatIndberetningsType` | Result-report type | character | code |
| `ResultatIndberetningsStatus` | Result-report status (complete/incomplete) | character | code |
| `ResultatVaerdi` | Result value (polymorphic) | character | value |
| `Dato_Resultat` | Result date | date | date |
| `Tidspunkt_Resultat` | Result time | character | value |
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
| `AktionsDiagnose` | Action diagnosis of the contact this result belongs to | character | code |
| `StartDato_Kontakt` | Start date of the contact this result belongs to | date | date |
| `SlutDato_Kontakt` | End date of the contact this result belongs to | date | date |
| `ForloebLabel` | Course-element label | character | code |
| `StartDato_Forloeb` | Start date of the course element | date | date |
| `SlutDato_Forloeb` | End date of the course element | date | date |
| `IndberetningsSystem` | Reporting system for the result | character | code |
| `PrioriteretFoedselsanmeldelse` | Priority birth-record indicator | numeric | code |
| `DW_EK_Kontakt` | LPR contact key | character | code |
| `DW_EK_Forloeb` | LPR course-element key | character | code |
| `DW_ID_Hjem` | Home/clinic birth paper-form key | character | code |

- **`ResultatIndberetningsStatus`:** See mfr_barn_resultater.yaml's ResultatIndberetningsStatus for the resolution-priority explanation - the same rule applies here for Vaegt_Mor, Hoejde_Mor and others.
- **`ResultatVaerdi`:** Branch on `ResultatType` before parsing, same trap as mfr_barn_resultater.yaml's ResultatVaerdi.
- **`AnsvarligRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`AnsvarligInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form results - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode.
- **`IndberetningsSystem`:** No `code_system` attached, same reasoning as mfr_barn_resultater.yaml's IndberetningsSystem.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Foedsel`.

**Joins to other registers:**

- `DW_EK_Foedsel` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_MOR_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_MOR_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>

**Worth knowing:**

- **`ResultatType`:** No `code_system` attached, same reasoning as mfr_barn_resultater.yaml's ResultatType.
