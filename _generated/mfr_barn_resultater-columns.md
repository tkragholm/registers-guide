<!-- Generated from schema/registers/mfr_barn_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_BARN_RESULTATER on one page](registers/mfr_barn_resultater.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Nyfoedt`** | Newborn key | character | join key |
| `ResultatType` | Result type | character | code |

<details>
<summary>All other columns (32)</summary>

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
| `DW_ID_Doed` | Stillbirth paper-form key | character | code |

- **`ResultatIndberetningsStatus`:** Several of mfr_nyfoedte's own resolved columns (Tobaksforbrug, Vaegt_Barn, Hoejde_Mor, and others) prioritise "komplet" (RAS01) results over "inkomplet" (RAS00) ones when more than one result exists for the same fact. Reproducing that resolution logic yourself means checking this column, not just the newest result.
- **`ResultatVaerdi`:** Reading this column as one consistent type will fail or silently coerce: for a `ResultatType` of RDA39 (weight) it is an integer number of grams, for RDA25 (smoking) or RDA41 (birthplace) it is itself an SKS code (RGAB*/RGAE*), for some boolean-style results 0 means "unknown" rather than "false" (not the usual R convention). Branch on `ResultatType` before parsing `ResultatVaerdi`, never parse it generically across the whole table.
- **`AnsvarligRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`AnsvarligInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form results - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode for the SHAK/SOR half.
- **`IndberetningsSystem`:** No `code_system` attached, same reasoning as the diagnosis tables' IndberetningsSystem: this column includes paper-form sources, unlike Forloeb/Kontakter/Procedurer's version which only exemplifies LPR2/LPR3.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Nyfoedt`.

**Joins to other registers:**

- `DW_EK_Nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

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

- **`ResultatType`:** No `code_system` attached: this is an open SKS result-type catalogue, not a small enumerated set, the same reasoning as ProcedureKode. Each RDAnn value determines both what ResultatVaerdi means and what data type it holds - see that column's reader_note.
