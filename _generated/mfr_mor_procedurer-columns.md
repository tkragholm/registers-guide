<!-- Generated from schema/registers/mfr_mor_procedurer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_MOR_PROCEDURER on one page](registers/mfr_mor_procedurer.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Foedsel`** | Birth event key | character | join key |
| `ProcedureKode` | Procedure, add-on, or indication code | character | code |
| `ProcedureType` | Procedure role | character | code |

<details>
<summary>All other columns (34)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `ProcedureType_Tekst` | Procedure role (text) | character | derived |
| `ProcedureKode_Parent` | Parent procedure code (when ProcedureType = +) | character | code |
| `ProcedureType_Parent` | Role of the parent procedure (when ProcedureType = +) | character | code |
| `ProcedureType_Parent_Tekst` | Role of the parent procedure, text (when ProcedureType = +) | character | derived |
| `StartDato_Procedure` | Procedure start date | date | date |
| `StartTidspunkt_Procedure` | Procedure start time | character | value |
| `SlutDato_Procedure` | Procedure end date | date | date |
| `SlutTidspunkt_Procedure` | Procedure end time | character | value |
| `ProducerendeRegion_Geo_Kode` | Geographic region of the producing unit (code) | character | code |
| `ProducerendeRegion_Geo_Tekst` | Geographic region of the producing unit (text) | character | derived |
| `ProducerendeRegion_Org_Kode` | Organisational region of the producing unit (code) | character | code |
| `ProducerendeRegion_Org_Tekst` | Organisational region of the producing unit (text) | character | derived |
| `ProducerendeInstitution_Kode` | Producing institution (code) | character | code |
| `ProducerendeInstitution_Tekst` | Producing institution (text) | character | derived |
| `ProducerendeInstitution_KodeType` | Code type of ProducerendeInstitution_Kode | character | code |
| `EnhedensSpecialer` | Specialties of the producing unit | character | value |
| `SOR_EjerEnhedsType` | SOR owner type (public/private) of the producing unit | character | code |
| `SOR_EnhedsType` | SOR unit type (clinical/administrative) | character | code |
| `SOR_SundhedsInstitution` | SOR health institution code | character | code |
| `SOR_Enhed` | SOR unit code | character | code |
| `SHAK_Sygehus` | SHAK hospital code (4 characters) | character | code |
| `SHAK_Afdeling` | SHAK department code (6 characters) | character | code |
| `SHAK_Afsnit` | SHAK ward code (7 characters) | character | code |
| `AktionsDiagnose` | Action diagnosis of the contact this procedure belongs to | character | code |
| `StartDato_Kontakt` | Start date of the contact this procedure belongs to | date | date |
| `SlutDato_Kontakt` | End date of the contact this procedure belongs to | date | date |
| `ForloebLabel` | Course-element label | character | code |
| `StartDato_Forloeb` | Start date of the course element | date | date |
| `SlutDato_Forloeb` | End date of the course element | date | date |
| `IndberetningsSystem` | Reporting system for the procedure | character | code |
| `PrioriteretFoedselsanmeldelse` | Priority birth-record indicator | numeric | code |
| `DW_EK_Kontakt` | LPR contact key | character | code |
| `DW_EK_Forloeb` | LPR course-element key | character | code |
| `DW_ID_Hjem` | Home/clinic birth paper-form key | character | code |

- **`ProcedureType_Parent`:** Narrower set, same as mfr_barn_procedurer.yaml's ProcedureType_Parent.
- **`ProducerendeRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`ProducerendeInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form procedures - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode for the SHAK/SOR half.
- **`IndberetningsSystem`:** Unlike mfr_barn_procedurer.yaml's IndberetningsSystem (examples only LPR2/LPR3), this column's examples include paper-form sources, so no `code_system` is attached - not confirmed to share `lprindberetningssystem`'s exact value set.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Foedsel`.

**Joins to other registers:**

- `DW_EK_Foedsel` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_MOR_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_MOR_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

<details class="rg-sys">
<summary><code>mfr_procedure_type</code> ProcedureType (MFR 2019+ satellite tables), 5 codes</summary>

::: {.rg-values}

`I`
:   Indikation

`P`
:   Procedure (efter LPR3) / Vigtigste operation i et operativt indgreb (før LPR3)

`D`
:   Deloperation, anden operation(er) i et operativt indgreb

`V`
:   Vigtigste operation i en afsluttet kontakt

`+`
:   Tillægskode, Samhørende operation eller Sideangivelse (før LPR3) / Tillægskode, Anvendt kontrast, Handlingsspecifikation, Personalekategori eller Sideangivelse (efter LPR3)

:::

</details>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

- **`mfr_procedure_type`:** Reading "P" as one stable category across the whole table conflates "the main operation" (pre-LPR3, one of three specific operation roles) with "any procedure at all" (post-LPR3, the default value for most rows). This will inflate counts of "main operations" for LPR3-era rows if not checked against IndberetningsSystem first. See ProcedureType_Parent for the narrower set of types (post-LPR3: only "P"; pre-LPR3: D/P/V) that a "+" add-on can actually attach to.
- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`mfr_procedure_type`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://sundhedsdatastyrelsen.dk/Media/638650989728109987/Dokumentation_Foedselsregisteret_2019_og_frem.xlsx).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>

**Worth knowing:**

- **`ProcedureKode`:** No `code_system` attached, same reasoning as mfr_barn_procedurer.yaml's ProcedureKode.
