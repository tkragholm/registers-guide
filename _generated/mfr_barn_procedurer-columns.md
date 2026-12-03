<!-- Generated from schema/registers/mfr_barn_procedurer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_BARN_PROCEDURER on one page](registers/mfr_barn_procedurer.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Nyfoedt`** | Newborn key | character | join key |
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
| `ProducerendeRegion_Kode` | Geographic region of the producing unit (code, legacy duplicate) | character | code |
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

- **`ProcedureType_Parent`:** Narrower than the full mfr_procedure_type lookup: after the LPR3 cutover only "P" is valid here (not "I"), before it only D/P/V - an add-on cannot itself be another add-on or, post-cutover, an indication.
- **`ProducerendeRegion_Kode`:** Appears to duplicate ProducerendeRegion_Geo_Kode exactly. Check both against `colnames()` on your own delivery before assuming which one to use.
- **`ProducerendeRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`ProducerendeInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Nyfoedt`.

**Joins to other registers:**

- `DW_EK_Nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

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

- **`mfr_procedure_type`:** Reading "P" as one stable category across the whole table conflates "the main operation" (pre-LPR3, one of three specific operation roles) with "any procedure at all" (post-LPR3, the default value for most rows). This will inflate counts of "main operations" for LPR3-era rows if not checked against IndberetningsSystem first. See ProcedureType_Parent for the narrower set of types (post-LPR3: only "P"; pre-LPR3: D/P/V) that a "+" add-on can actually attach to.
- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`mfr_procedure_type`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://sundhedsdatastyrelsen.dk/Media/638650989728109987/Dokumentation_Foedselsregisteret_2019_og_frem.xlsx).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>

**Worth knowing:**

- **`ProcedureKode`:** No `code_system` attached: the SKS procedure catalogue is an open space, the same reasoning as mfr_nyfoedte.yaml's Kejsersnit column and kont_type.yaml's own reader_note on the same issue.
