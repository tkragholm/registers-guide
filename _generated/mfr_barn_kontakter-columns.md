<!-- Generated from schema/registers/mfr_barn_kontakter.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR_BARN_KONTAKTER on one page](registers/mfr_barn_kontakter.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_Nyfoedt`** | Newborn key | character | join key |
| `StartDato_Kontakt` | Contact start date | date | date |

<details>
<summary>All other columns (37)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `AktionsDiagnose` | Action diagnosis | character | code |
| `KontaktAarsag` | Contact reason | character | code |
| `Prioritet` | Priority (acute/planned) | character | code |
| `KontaktType` | Contact type | character | code |
| `StartTidspunkt_Kontakt` | Contact start time | character | value |
| `SlutDato_Kontakt` | Contact end date | date | date |
| `SlutTidspunkt_Kontakt` | Contact end time | character | value |
| `Alder_Ind_Aar` | Child's age in years at contact start | numeric | value |
| `Alder_Ind_Dage` | Child's age in days at contact start | numeric | value |
| `Alder_Ud_Aar` | Child's age in years at contact end | numeric | value |
| `Alder_Ud_Dage` | Child's age in days at contact end | numeric | value |
| `HenvisningsMaade` | Referral method | character | code |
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
| `ForloebLabel` | Course-element label the contact belongs to | character | code |
| `StartDato_Forloeb` | Start date of the course element the contact belongs to | date | date |
| `SlutDato_Forloeb` | End date of the course element the contact belongs to | date | date |
| `IndberetningsSystem` | Reporting system for the contact | character | code |
| `PrioriteretFoedselsanmeldelse` | Priority birth-record indicator | numeric | code |
| **`DW_EK_Kontakt`** | LPR contact key | character | join key |
| `DW_EK_Forloeb` | LPR course-element key this contact belongs to | character | code |

- **`AnsvarligRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- **`AnsvarligInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode.
- **`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice of birth contact when a child has more than one candidate. Same logic as mfr_barn_forloeb.yaml's column of the same name.
- **`DW_EK_Kontakt`:** Same key space as lpr_a_kontakt's dw_ek_kontakt: a birth-related contact found here should also be findable there, if you need LPR detail this satellite table does not carry.

</details>

**Join key:** `DW_EK_Nyfoedt`.

**Joins to other registers:**

- `DW_EK_Nyfoedt` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_BARN_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

<details class="rg-sys">
<summary><code>kont_type</code> Contact type (LPR3 kont_type), not listed</summary>

Not listed here - see [DST's classification](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15700/LPR_indberetningsvejledning_v.1.2.pdf)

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
- **`kont_type`:** `ALCA00` means physical attendance, which is the closest LPR3 gets to LPR2's inpatient flag. It marks attendance, not admission, so a study that treats it as "was admitted" will include outpatient visits. Check what your own delivery holds before filtering: single digits and SKS codes have been seen side by side in the same year, so `kont_type == "ALCA00"` can silently drop rows that are the same kind of contact recorded in the other form. Cross-tabulate it against `lprindberetningssystem` first. MiniPAS was the route private providers reported through, so the two forms are not only two notations, they are also two different parts of the health service.
- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`kont_type`:** [Vejledning til indberetning til LPR3](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15700/LPR_indberetningsvejledning_v.1.2.pdf), published on [medinfo.dk](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
