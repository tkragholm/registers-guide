<!-- Generated from schema/registers/lpr_a_kontakt.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_KONTAKT on one page](registers/lpr_a_kontakt.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`dw_ek_kontakt`** | Contact identifier | character | join key |
| `dw_ek_forloeb` | Course identifier | character | code |
| `pnr` | Personal identifier | character | identifier |
| `kont_starttidspunkt` | Contact start | datetime | date |
| `kont_sluttidspunkt` | Contact end | datetime | date |
| `kont_type` | Contact type | character | code |
| `lprindberetningssystem` | Reporting system | character | code |
| `adiag` | Primary diagnosis | character | code |
| `prioritet` | Priority | character | code |
| `kont_ans_hovedspec` | Responsible main specialty | character | code |
| `year` | Register year | integer | date |

<details>
<summary>All other columns (43)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `dw_sk_sygehusophold` | Hospital stay identifier | character | code |
| `dw_ek_helbredsforloeb` | Health course identifier | character | code |
| `dw_ek_borger` | Citizen identifier | character | code |
| `adiag_tekst` | Primary diagnosis, text | character | value |
| `kont_type_tekst` | Contact type, text | character | value |
| `kont_patient_type` | Patient type | character | code |
| `kont_patient_type_tekst` | Patient type, text | character | value |
| `prioritet_tekst` | Priority, text | character | value |
| `kont_aarsag` | Reason for the contact | character | code |
| `kont_aarsag_tekst` | Reason for the contact, text | character | value |
| `kont_henv_aarsag` | Referral reason | character | code |
| `kont_henv_aarsag_tekst` | Referral reason, text | character | value |
| `kont_henv_maade` | Referral mode | character | code |
| `kont_henv_maade_tekst` | Referral mode, text | character | value |
| `kont_henv_instans` | Referring body | character | code |
| `kont_henv_tidspunkt` | Referral time | datetime | date |
| `kont_indb_tidspunkt` | Reporting time | datetime | date |
| `beh_starttidspunkt` | Treatment start | datetime | date |
| `flag_kont_afsluttet` | Contact closed flag | numeric | code |
| `kont_ans` | Responsible unit | character | code |
| `kont_ans_inst` | Responsible institution | character | code |
| `kont_ans_hovedspec_shak` | Responsible main specialty, SHAK | character | code |
| `kont_ans_geo_reg` | Region of the treating unit, geographic | character | code |
| `kont_ans_geo_reg_tekst` | Region of the treating unit, text | character | value |
| `kont_ans_org_reg` | Region of the treating unit, organisational | character | code |
| `kont_ans_org_reg_tekst` | Organisational region, text | character | value |
| `kont_inst_ejertype` | Institution ownership type | character | code |
| `kont_fir_kode` | Company code | character | code |
| `kont_fir_tekst` | Company, text | character | value |
| `kont_fritvalg` | Free choice of hospital | character | code |
| `kont_fritvalg_tekst` | Free choice, text | character | value |
| `kont_lpr_entity_id` | LPR entity identifier | character | code |
| `borger_koen` | Sex | character | code |
| `borger_foedselsdato` | Date of birth | date | date |
| `borger_doedsdato` | Date of death | date | date |
| `borger_alder_aar_ind` | Age in years at contact start | numeric | value |
| `borger_alder_aar_ud` | Age in years at contact end | numeric | value |
| `borger_bo_kom` | Municipality of residence | character | code |
| `borger_bo_kom_tekst` | Municipality of residence, text | character | value |
| `borger_bo_reg` | Region of residence | character | code |
| `borger_bo_reg_tekst` | Region of residence, text | character | value |
| `cprtjek` | CPR check | character | code |
| `cprtype` | CPR type | character | code |

- **`dw_sk_sygehusophold`:** A stay can gather several contacts. Counting rows here is not the same as counting admissions.
- **`dw_ek_borger`:** An internal person key. Use pnr for joins to other registers; this one does not travel outside LPR3.
- **`kont_indb_tidspunkt`:** When the contact was reported, not when it happened. Recent months look incomplete because reporting lags.
- **`flag_kont_afsluttet`:** An open contact has no end time yet, so durations computed near the end of the data are wrong rather than missing.
- **`borger_koen`:** Sex as recorded on the contact, as text rather than a number. **No published source gives its value set, so this schema records none.** Checked without success: Sundhedsdatastyrelsen's Vejledning til LPR3_F, which documents these very research tables; the LPR3 reporting guidance; esundhed's LPR documentation, which covers LPR2 only; and DST's variable list, which names the column but gives neither label nor values. Treat this as settled rather than as something still to look up. The neighbouring register is no guide either: LPR2's c_sex switched from 1/2 to M/K in 2005, so both codings exist in the family and neither can be assumed here. If you need sex as a study variable, take koen from BEF, which is documented and stable; if you need what the hospital recorded, check what your own column contains before filtering on it.
- **`borger_foedselsdato`:** A copy from CPR carried on the contact, so it only exists for people who had a hospital contact. BEF is the source to use for a study variable.
- **`borger_doedsdato`:** A death date carried on the contact. It is not a death register: use DOD for mortality, or you only see people who had a hospital contact.

</details>

*DST publishes no labels for 53 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_DIAGNOSE** (one-to-many).

<details>
<summary>Value sets for the coded columns (5)</summary>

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

<details class="rg-sys">
<summary><code>icd10_sks</code> ICD-10, Danish SKS form (D-prefixed), not listed</summary>

Not listed here - see [DST's classification](https://medinfo.dk/sks/brows.php)

</details>

<details class="rg-sys">
<summary><code>reg</code> Region, 6 codes</summary>

::: {.rg-values}

`0`
:   Uoplyst

`81`
:   Region Nordjylland

`82`
:   Region Midtjylland

`83`
:   Region Syddanmark

`84`
:   Region Hovedstaden

`85`
:   Region Sjælland

:::

</details>

<details class="rg-sys">
<summary><code>kom</code> Kommunekode (municipality code), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom)

</details>

- **`kont_type`:** `ALCA00` means physical attendance, which is the closest LPR3 gets to LPR2's inpatient flag. It marks attendance, not admission, so a study that treats it as "was admitted" will include outpatient visits. Check what your own delivery holds before filtering: single digits and SKS codes have been seen side by side in the same year, so `kont_type == "ALCA00"` can silently drop rows that are the same kind of contact recorded in the other form. Cross-tabulate it against `lprindberetningssystem` first. MiniPAS was the route private providers reported through, so the two forms are not only two notations, they are also two different parts of the health service.
- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.
- **`icd10_sks`:** The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- **`reg`:** DST's published classification writes these codes as text with a leading zero, "081" to "085". Check with `count(reg)` whether your delivery holds the number 81 or the text "081" before you filter on it. In R, `"081" == 81` is FALSE, so a filter written for one form returns nothing on the other. Code 0 for unknown is not in DST's published classification. Check with `count(reg)` whether your delivery uses it or leaves the value empty. Do not confuse these with AMT, the pre-2007 counties, which has 16 codes in the ranges 11-14, 21-24, 31-37 and 88. Different geography, different era.
- **`kom`:** These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality - confirmed for two reused codes against a current-only DST source: 707 is Norddjurs today, not its pre-2007 meaning, and likewise 849 is Jammerbugt. `lookup:` below covers only this post-2007 set (99 entries), not the full 278-code `values_from` file. Christiansø (411) is included in `lookup:` even though it is not a municipality (see description above): it is a real value a `kom` column can hold, and DST's own current-only classification lists it as its own area code alongside the 98 municipalities. Excluding it would just move the "unhandled code" problem this fix is meant to solve onto that one value.

Where these values come from:

- **`kont_type`:** [Vejledning til indberetning til LPR3](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15700/LPR_indberetningsvejledning_v.1.2.pdf), published on [medinfo.dk](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).
- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`reg`:** [DST's classification of regions, landsdele and municipalities](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/nuts) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5d18d1e0-400b-4505-92ad-6782915980a3csv_da)).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).

</details>

**Worth knowing:**

- **`dw_ek_kontakt`:** The key the diagnosis and procedure tables join on. Sundhedsdatastyrelsen's guide to its own LPR3 research model (Vejledning til LPR3_F, 2023, https://sundhedsdatastyrelsen.dk/media/16364/Vejledning%20til%20LPR3_F.pdf) says the dw_ek keys are made by Sundhedsdatastyrelsen and stay the same when a report is updated. They only change if the whole LPR3 base model is reloaded. That is the opposite of LPR2's recnum. DST does not document whether LPR_A carries the same keys, so treat this as likely, not confirmed.
- **`dw_ek_forloeb`:** One level above the contact: a course of treatment can span several contacts, so joining on this is not the same as joining on the contact. Procedures and results registered on the course rather than on a contact hang on dw_ek_forloeb, and this column is the way to reach them when the course table is not delivered (Vejledning til LPR3_F, sections 3.4 and 3.7).
- **`kont_starttidspunkt`:** A datetime, not a date. as.Date() it before comparing with an index date.
- **`lprindberetningssystem`:** Filter to "LPR3". The table reaches back to 2017, and the outpatient contacts from before March 2019 are also in LPR2, so combining the two without this filter counts the same contact twice. This is a different thing from LPR_F vs LPR_A: those are two file formats, a choice made before you even open a file, not a value this column can hold. See the lprindberetningssystem code system for the full value set and its confidence levels.
- **`adiag`:** The contact's action diagnosis, repeated here so simple analyses need not join lpr_a_diagnose. Secondary diagnoses are only in the diagnosis table, so filtering on this column alone misses them.
- **`prioritet`:** The code ATA1 marks an acute contact. Together with the contact's duration this is how LPR3 substitutes for LPR2's c_pattype.
- **`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column.
