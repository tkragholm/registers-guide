<!-- Generated from schema/registers/dodsaars.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of DODSAARS on one page](registers/dodsaars.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`pnr`** | Personal identifier | character | join key |
| `d_dodsdto` | Date of death | date | date |
| `c_dodsmaade` | Manner of death | character | code |
| `c_dod1` | Underlying cause of death | character | code |
| `c_dod2` | Contributing cause of death 2 | character | code |
| `c_dod3` | Contributing cause of death 3 | character | code |
| `c_dod4` | Contributing cause of death 4 | character | code |
| `year` | Register year | integer | date |

<details>
<summary>All other columns (27)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_dodskom` | Municipality of death | character | code |
| `c_attart` | Type of certificate | character | code |
| `c_sex` | Sex | character | code |
| `v_alder` | Age at death | numeric | value |
| `daar` | Year of death | integer | date |
| `c_bopkom` | Municipality of residence at death | character | code |
| `c_handsted` | Place of the event | character | code |
| `c_liste_14` | Cause group, 14-item list | character | code |
| `c_liste_49` | Cause group, 49-item list | character | code |
| `c_liste_65` | Cause group, 65-item list | character | code |
| `cprtjek` | CPR check | character | code |
| `cprtype` | CPR type | character | code |
| `c_aldertim` | Age at death in hours | numeric | value |
| `c_atckode1` | Medicine code 1 (ATC) | character | code |
| `c_atckode2` | Medicine code 2 (ATC) | character | code |
| `c_atckode3` | Medicine code 3 (ATC) | character | code |
| `c_atckode4` | Medicine code 4 (ATC) | character | code |
| `c_civstd` | Marital status | character | code |
| `c_institut` | Place of death for a natural death | character | code |
| `c_obduktio` | Autopsy indication | character | code |
| `c_operatio` | Surgery indication | character | code |
| `c_u28dg` | Death under 28 days of age | numeric | value |
| `c_ulyktype` | Type of accident | character | code |
| `v_aldermdr` | Age in months | numeric | value |
| `v_bopamt` | County of residence | numeric | value |
| `v_dodsamt` | County of death | numeric | value |
| `v_klok` | Time of death | numeric | value |

- **`c_attart`:** Sundhedsdatastyrelsen gives it for 1971-1996 and 2000 only.
- **`c_aldertim`:** Only 1980-1996 per Sundhedsdatastyrelsen. 1980 differs from the other years: besides the values 0-9 it holds values above 10.
- **`c_atckode1`:** Only filled in 1999-2001.
- **`c_atckode2`:** Only filled in 1999-2001.
- **`c_atckode3`:** Only filled in 1999-2001.
- **`c_atckode4`:** Only filled in 1999-2001.
- **`c_obduktio`:** Sundhedsdatastyrelsen gives it for 1971-1996 and 1998-2001, so 1997 is missing.
- **`c_u28dg`:** Only 1977-1996 per Sundhedsdatastyrelsen.
- **`c_ulyktype`:** Only 1977-1993 per Sundhedsdatastyrelsen.

</details>

*DST publishes no labels for 4 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 29 of these 35 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (5)</summary>

<details class="rg-sys">
<summary><code>c_dodsmaade</code> Doedsmaade, to 2001 (DAR t_dodsaarsag_1), 5 codes</summary>

::: {.rg-values}

`1`
:   Naturlig død

`2`
:   Ulykke

`3`
:   Selvmord

`4`
:   Drab/vold

`5`
:   Uoplyst

:::

</details>

<details class="rg-sys">
<summary><code>kom</code> Kommunekode (municipality code), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom)

</details>

<details class="rg-sys">
<summary><code>icd10</code> ICD-10 (WHO form), not listed</summary>

Not listed here - see [DST's classification](https://icd.who.int/browse10/)

</details>

<details class="rg-sys">
<summary><code>atc</code> ATC (Anatomical Therapeutic Chemical), not listed</summary>

Not listed here - see [DST's classification](https://atcddd.fhi.no/atc/structure_and_principles/)

</details>

<details class="rg-sys">
<summary><code>icd8</code> ICD-8, not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer)

</details>

- **`c_dodsmaade`:** Two separate traps. First, this code set is NOT the one used from 2002: in dodsaasg the same column holds `c_dodsmaade_2002`, where 1 is Voldshandling rather than Naturlig død. Second, code 4 changed meaning. It was Selvmord until 31 December 1990 and Drab/vold from 1 January 1991. dodsaars runs from 1970 to 2001 and so contains both, in one column, with nothing to tell them apart except the date of death. Reading code 4 as one thing across the whole register counts homicides as suicides or the reverse. Codes 6 (Drab/vold) and 9 (Uoplyst) belong only to the old set and stop at the end of 1990; codes 3 and 5 only start in 1991.
- **`kom`:** These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality - confirmed for two reused codes against a current-only DST source: 707 is Norddjurs today, not its pre-2007 meaning, and likewise 849 is Jammerbugt. `lookup:` below covers only this post-2007 set (99 entries), not the full 278-code `values_from` file. Christiansø (411) is included in `lookup:` even though it is not a municipality (see description above): it is a real value a `kom` column can hold, and DST's own current-only classification lists it as its own area code alongside the 98 municipalities. Excluding it would just move the "unhandled code" problem this fix is meant to solve onto that one value.
- **`icd10`:** Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- **`atc`:** As a rule, filter on the full 7-character code rather than on the level columns: `atc2` holds three characters, so a longer pattern matched against it can never match, and it returns nothing at all with no error. The level columns are well suited to grouping, and to filtering when every code you want is the same length as the column.
- **`icd8`:** A study whose period starts before 1994 is reading two classifications out of one column. ICD-10 codes match nothing in the early years, and the usual substr(c_diag, 2, 4) returns a meaningless fragment of an ICD-8 code rather than failing, so nothing tells you it went wrong.

Where these values come from:

- **`c_dodsmaade`:** [Kodeark for Doedsaarsagsregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Doedsaarsagsregisteret/17_Kodeark_DAR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=17).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`atc`:** [WHO ATC/DDD Index](https://atcddd.fhi.no/atc/structure_and_principles/).
- **`icd8`:** [Retired classification, no current DST page](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer).

</details>

**Worth knowing:**

- **`d_dodsdto`:** A date of death exists here, but the register stops in 2001. Censor on DOD instead, which covers the whole period.
- **`c_dod1`:** The underlying cause. Coded in the ICD revision in force at the time of death, so the code system changes inside the register's own lifetime.
- **`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column.
