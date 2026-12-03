<!-- Generated from schema/registers/mfr_barn_diagnoser.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_BARN_DIAGNOSER on one page](registers/mfr_barn_diagnoser.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Nyfoedt`** | Newborn key | character | join key |
| `DiagnoseKode` | Diagnosis, contact-reason, or add-on code | character | code |
| `DiagnoseType` | Diagnosis role | character | code |

<details>
<summary>All other columns (18)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `DiagnoseType_Tekst` | Diagnosis role (text) | character | derived |
| `SenereAfkraeftet` | Later disproven | character | code |
| `DiagnoseKode_Parent` | Parent diagnosis code (when DiagnoseType = +) | character | code |
| `DiagnoseType_Parent` | Role of the parent diagnosis (when DiagnoseType = +) | character | code |
| `DiagnoseType_Parent_Tekst` | Role of the parent diagnosis, text (when DiagnoseType = +) | character | derived |
| `SenereAfkraeftet_Parent` | Whether the parent diagnosis was later disproven (when DiagnoseType = +) | character | code |
| `AktionsDiagnose` | Action diagnosis of the contact this row belongs to | character | code |
| `StartDato_Kontakt` | Start date of the contact this row belongs to | date | date |
| `SlutDato_Kontakt` | End date of the contact this row belongs to | date | date |
| `ForloebLabel` | Course-element label (via the contact) | character | code |
| `StartDato_Forloeb` | Start date of the course element (via the contact) | date | date |
| `SlutDato_Forloeb` | End date of the course element (via the contact) | date | date |
| `Indberetningssystem` | Reporting system for the diagnosis | character | code |
| `PrioriteretFoedselsanmeldelse` | Priority birth-record indicator | numeric | code |
| **`DW_EK_Kontakt`** | LPR contact key | character | join key |
| `DW_EK_Forloeb` | LPR course-element key | character | code |
| `DW_ID_Hjem` | Home/clinic birth paper-form key | character | code |
| `DW_ID_Doed` | Stillbirth paper-form key | character | code |

- **`SenereAfkraeftet`:** A pre-LPR3 "Nej" here does not mean the diagnosis was verified, it means the concept of tracking retraction did not exist yet and everything defaults to "Nej". Do not treat pre- and post-cutover "Nej" as equally informative.
- **`DiagnoseType_Parent`:** A narrower set than the full mfr_diagnose_type lookup: only A/B/C/G/H/M are valid here (no K or +), since an add-on cannot itself be a contact reason or another add-on.
- **`Indberetningssystem`:** No `code_system` attached, same reasoning as mfr_nyfoedte.yaml's IndberetningsSystem_Barn: this column also covers non-LPR paper-form sources, so it is not confirmed to share `lprindberetningssystem`'s exact value set. Confirm with `count(Indberetningssystem)` before filtering on it.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Nyfoedt`.

**Joins to other registers:**

- `DW_EK_Nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_BARN_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

<details class="rg-sys">
<summary><code>mfr_diagnose_type</code> DiagnoseType (MFR 2019+ satellite tables), 8 codes</summary>

::: {.rg-values}

`A`
:   Aktionsdiagnose

`B`
:   Bidiagnose

`C`
:   Komplikation

`G`
:   Grundmorbus

`H`
:   Henvisningsdiagnose

`K`
:   Kontaktårsag

`M`
:   Midlertidig diagnose

`+`
:   Tillægskode, Lokal recidiv, Metastase eller Sideangivelse

:::

</details>

- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- **`mfr_diagnose_type`:** When DiagnoseType is "+", DiagnoseKode is an add-on that only makes sense attached to another diagnosis: that parent diagnosis, its own type, and whether it was later disproven live in DiagnoseKode_Parent, DiagnoseType_Parent and SenereAfkraeftet_Parent on the same row, not in DiagnoseKode itself. `tobaksforbrug`'s DUT* codes and `mfr_fosterpraesentation`'s DUP* codes are exactly this kind of "+" add-on code before the LPR3 cutover.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`mfr_diagnose_type`:** [Sundhedsdatastyrelsen: Dokumentation af Fødselsregisteret 2019 og frem, sheet Kolonner](https://sundhedsdatastyrelsen.dk/Media/638650989728109987/Dokumentation_Foedselsregisteret_2019_og_frem.xlsx).

</details>

**Worth knowing:**

- **`DiagnoseKode`:** `code_system: icd10` fits the diagnosis case only: this column also holds non-ICD-10 SKS add-on and contact-reason codes (see DiagnoseType), which will not resolve against the ICD-10 lookup. Check DiagnoseType before assuming a value here is a diagnosis.
