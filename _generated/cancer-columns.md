<!-- Generated from schema/registers/cancer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of CANCER on one page](registers/cancer.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `c_icd10` | ICD10 diagnose | character | code | 1978 to 2024 |
| `c_morfo03` | ICD3 - Histologi og morfologi | character | code | 1978 to 2024 |
| `c_topo3` | Tumorens lokalisation | character | code | 1978 to 2024 |
| `d_diagnosedato` | Diagnosedato | date | date |  |
| **`k_cprnr`** | CPR-nummer | character | join key |  |
| `k_tumornr` | Tumor løbenr. | character | code |  |
| `v_diagnosealder` | Patientens alder | numeric | value |  |

<details>
<summary>All other columns (28)</summary>

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `c_amtf07` | Amtskode | character | code | 1968 to 2006 |
| `c_behandling` | Behandlingskode | character | code | 1943 to 2003 |
| `c_diaggr` | Diagnosegruppering ICD7 | character | code |  |
| `c_diaggr_kp` | Diagnosegruppering KP | character | code | 1978 to 2024 |
| `c_diaggr_nordcan` | Diagnosegruppering NordCan | character | code |  |
| `c_grad` | Gradering | character | code | 1943 to 2008 |
| `c_idc7` | ICD7 diagnose | character | code | 1943 to 1977 |
| `c_komf07` | Patientens bopælskommune | character | code | 1968 to 2006 |
| `c_kommune` | Bopælskommune | character | code | 1978 to 2024 |
| `c_lateral` | Lateralitet | character | code |  |
| `c_makrogrundlag` | Makroskopisk grundlag | character | code |  |
| `c_mikrogrundlag` | Mikroskopisk grundlag | character | code |  |
| `c_orggr` | ICD7 diagnosegruppering | character | code |  |
| `c_orggr_idc10` | ICD10 diagnosegruppering | character | code | 1978 to 2024 |
| `c_region` | Patientens bopælsregion | character | code | 2006 to 2024 |
| `c_sarc` | Sarcom. eller ej | character | code | 1943 to 2006 |
| `c_sex` | Patientens køn | character | code |  |
| `c_status` | Patientens status | character | code |  |
| `c_tnm_m` | Angiver fjernmetastaser | character | code | 2004 to 2024 |
| `c_tnm_n` | Angiver lymfeknudemetastaser | character | code | 2004 to 2024 |
| `c_tmn_t` | Størrelse af tumor | character | code | 2004 to 2024 |
| `c_udbred` | Tumorens udbredelse | character | code | 1943 to 2003 |
| `c_udbred_klassifikation` | Anvendt udbredelsesklassifikation | character | code |  |
| `c_aa` | Ann Arbour klassifikation | character | code | 2004 to 2024 |
| `d_fdsdato` | Fødselsdato | date | date |  |
| `d_statdato` | Status dato | date | date |  |
| `v_diagmd` | Diagnosemåned | numeric | value |  |
| `v_diagaar` | Diagnoseår | numeric | value |  |

- **`c_grad`:** Only filled in for urinary tract tumours.
- **`c_idc7`:** ICD-7, the coding used before ICD-10. A series running back before 1978 needs both this and c_icd10.
- **`c_udbred`:** Replaced by the TNM columns and Ann Arbor from 2004, when the register moved from paper coding to electronic reporting through LPR. Nothing maps one to the other, so a stage variable across 2004 is two different things.

</details>

**Join key:** `k_cprnr`.

**Joins to other registers:**

- `k_cprnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

<details class="rg-sys">
<summary><code>kom</code> Kommunekode (municipality code), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom)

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

- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- **`kom`:** These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality - confirmed for two reused codes against a current-only DST source: 707 is Norddjurs today, not its pre-2007 meaning, and likewise 849 is Jammerbugt. `lookup:` below covers only this post-2007 set (99 entries), not the full 278-code `values_from` file. Christiansø (411) is included in `lookup:` even though it is not a municipality (see description above): it is a real value a `kom` column can hold, and DST's own current-only classification lists it as its own area code alongside the 98 municipalities. Excluding it would just move the "unhandled code" problem this fix is meant to solve onto that one value.
- **`reg`:** DST's published classification writes these codes as text with a leading zero, "081" to "085". Check with `count(reg)` whether your delivery holds the number 81 or the text "081" before you filter on it. In R, `"081" == 81` is FALSE, so a filter written for one form returns nothing on the other. Code 0 for unknown is not in DST's published classification. Check with `count(reg)` whether your delivery uses it or leaves the value empty. Do not confuse these with AMT, the pre-2007 counties, which has 16 codes in the ranges 11-14, 21-24, 31-37 and 88. Different geography, different era.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`reg`:** [DST's classification of regions, landsdele and municipalities](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/nuts) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5d18d1e0-400b-4505-92ad-6782915980a3csv_da)).

</details>

**Worth knowing:**

- **`c_icd10`:** The modern diagnosis code. Older years also carry ICD-7 in c_idc7, so a series running back before ICD-10 has to use both.
- **`c_morfo03`:** Histology and morphology, ICD-O-3. Together with c_topo3 (site) this is what distinguishes tumour types; the ICD-10 code alone does not. M9999X is not an ordinary missing value: the cancer logic sets it as a temporary placeholder when it cannot match a tumour to a confirmed morphology from the Danish Pathology Register, or not within the expected time window of the diagnosis date. It is cleared later by manual review once the real morphology is found. Filtering out only blank/NA values will not catch it.
- **`d_diagnosedato`:** The diagnosis date, which is the incidence date for this register.
- **`k_cprnr`:** The person key. Named k_cprnr rather than pnr, so rename before joining to a DST register.
- **`k_tumornr`:** One person can appear several times: the register counts incident tumours, not people. Deduplicating on the person alone collapses second primaries.
- **`v_diagnosealder`:** Age at diagnosis, precomputed. Recompute from d_fdsdato if your index date differs.
