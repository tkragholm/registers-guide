<!-- Generated from schema/registers/ftbarn.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of FTBARN on one page](registers/ftbarn.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`PNR`** | Personal identifier | character | join key |
| `FOED_DAG` | Date of birth | date | date |
| `LEVENDE_ELLER_DOEDFOEDT` | Live birth or stillbirth | character | code |

<details>
<summary>All other columns (31)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `FOEDAAR` | Year of birth | numeric | value |
| `KOEN` | Sex | character | code |
| `FLERFOLD` | Multiple birth (single, twin, triplet, quadruplet) | character | code |
| `VAEGT_BARN` | Birth weight in grams (from MFR) | numeric | value |
| `LAENGDE_BARN` | Birth length in cm (from MFR) | numeric | value |
| `MFR_OPLYSNING` | Child found in the Medical Birth Register (MFR) | character | code |
| `FOEDREG_DK` | Birth registered with a Danish authority code | character | code |
| `FOEDREG_KODE` | Birth registration authority code | character | code |
| `FOEDTE_POPULATION` | Population boundary relative to DST's births statistics | character | code |
| `INDDAG` | Child's age in days at first CPR registration | numeric | value |
| `CPRTJEK` | CPR check | character | code |
| `CPRTYPE` | CPR type | character | code |
| `MOR1` | Earliest registered mother | character | code |
| `MOR2` | Latest mother, if different from mor1 | character | code |
| `MOR_ALDER` | Mother's age | numeric | value |
| `MOR_ALDER_ULT` | Mother's age at the end of the year | numeric | value |
| `MOR_FOED_ADOP` | Mother's relation to the child (adoptive or other non-biological) | character | code |
| `MOR_KOEN` | Mother's (mor1) sex | character | code |
| `MOR_VFRA` | Date the current mother became the parent | character | value |
| `M_KILDE` | Source of the mor1 information | character | code |
| `FAR1` | Earliest registered father/co-mother | character | code |
| `FAR2` | Latest father/co-mother, if different from far1 | character | code |
| `FAR_ALDER` | Father's (far1) age on the child's birthday | numeric | value |
| `FAR_ALDER_ULT` | Father's (far1) age at the end of the birth year | numeric | value |
| `FAR_FOED_ADOP` | Father's relation to the child (adoptive or other non-biological) | character | code |
| `FAR_KOEN` | Father's (far1) sex | character | code |
| `FAR_VFRA` | Date the current father/co-mother became the parent | character | value |
| `F_KILDE` | Source of the far1 information | character | code |
| `B_KILDE` | Source of the child's data | character | code |
| `MDOED` | Death marker (stillborn, died in first year, survived first year, died later) | character | code |
| `VERSION` | Module data version | character | value |

- **`KOEN`:** Not confirmed against either `koen` (DST's numeric 1/2/9) or `mfr_koen` (SDS's letter K/M/Ukendt): DST's page for this register gives no value definitions at all, so which encoding this register actually uses is unverified. Check with `table()` on real data before assuming either.
- **`FLERFOLD`:** 1 single, 2 twin, 3 triplet, 4 quadruplet (DST's TIMES page for FLERFOLD, https://www.dst.dk/da/Statistik/dokumentation/Times/fertilitetsdatabasen/flerfold). DST groups children as one multiple birth if they have the same mother and birth dates less than 30 days apart (births in the MFR) or at most one day apart (other births).
- **`VAEGT_BARN`:** -1 likely means not stated, matching mfr_nyfoedte's own Vaegt_Barn convention, per DST's October 2025 change note - not independently confirmed on this register's own variable-list page.
- **`MFR_OPLYSNING`:** The explicit link to the Medical Birth Register: this column is Sundhedsdatastyrelsen's own confirmation that FTBARN draws medical birth detail from MFR, not DST inventing an equivalent independently. Exact meaning of its values is not documented on DST's page.
- **`CPRTJEK`:** Likely a CPR-number validity check, by name analogy to mfr_er_cprnummer_gyldigt - not confirmed to share that code system's values, since DST's page for this register defines neither.
- **`MOR1`:** The earliest mother registered for this child. MOR1 and MOR2 can differ: CRS parental links are sometimes corrected or reassigned after the fact (e.g. following a legal dispute or a data error), and this register keeps both the original and the current answer rather than silently overwriting one with the other.
- **`MOR2`:** The current/most recently registered mother. See MOR1's reader_note.
- **`MOR_FOED_ADOP`:** Whether the registers point to an adoptive or other non-biological relation between mor1 and the child. Codes 21-23 are a presumed biological relation. It is presumed, and the variable cannot be used to count adoptions. Code 14 is not an adoption: it marks a parent of the other sex than the column. Unknown (99) for children born 2019-2023 in version 2, and other values by mistake in version 1, so check `version`.
- **`FAR1`:** The earliest father registered for this child. See MOR1's reader_note - same pattern, paternal side.
- **`FAR_FOED_ADOP`:** Whether the registers point to an adoptive or other non-biological relation between far1 and the child. Codes 21-23 are a presumed biological relation. It is presumed, and the variable cannot be used to count adoptions. Code 14 is not an adoption: it marks a parent of the other sex than the column. Unknown (99) for children born 2019-2023 in version 2, and other values by mistake in version 1, so check `version`.

</details>

*No published source gives a data type for 33 of these 34 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR`.

**Joins to other registers:**

- `PNR` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>foed_adop</code> Forælderrelation (MOR_FOED_ADOP, FAR_FOED_ADOP), 17 codes</summary>

::: {.rg-values}

`0`
:   Ingen forælder på pladsen

`11`
:   Adoptivrelation iflg. Adoptionsregister

`12`
:   Barn i Adoptionsregister, men adoptivrelationen kan være med anden forælder

`14`
:   Forælder har andet køn (far er kvinde eller mor er mand)

`15`
:   Adoptionsmarkering i CPR

`16`
:   Kun mødre: CPR-relation er først gældende fra efter barnet er 30 dage gammelt

`17`
:   Kun mødre: Adoptionsmarkering i tidligere FTDB

`18`
:   Kun mødre til børn født efter 1. januar 1991: Barnet er fødselsregistreret i udlandet, mens mor er bosiddende i DK

`21`
:   Forælder registreret kort efter fødsel

`22`
:   Forælder registreret kort efter fødsel, barnet adopteret efterfølgende

`23`
:   Forælder registreret kort efter fødsel, barnet adopteret efterfølgende, adoption ophævet

`31`
:   Barn er indvandrer

`32`
:   Barn er fødselsregistreret i udlandet

`33`
:   Barn født før 1973

`35`
:   Barn født i udlandet eller før 1973 og efterfølgende adopteret

`39`
:   Øvrige forælderrelationer

`99`
:   Uoplyst

:::

</details>

- **`foed_adop`:** DST groups the codes: 11-18 presumed non-biological, 21-23 presumed biological, 30-39 other (born abroad, born before 1973, or no sign of adoption or early registration). The relation is presumed, since DST says a biological relation can only be determined with a DNA test. The variable cannot be used to count adoptions. In version 2 of the tables for reference years 2019-2023 both columns are set to unknown (99). DST gives that code in the FTBARN register history, not in the value list. The grouping text for the father column gives 1991 instead of 1973 as the cut-off for the group 30-39.

Where these values come from:

- **`foed_adop`:** [DST TIMES documentation: MOR_FOED_ADOP (value set D101500.TXT_FER_FOED_ADOP)](https://www.dst.dk/da/Statistik/dokumentation/Times/fertilitetsdatabasen/mor-foed-adop).

</details>

**Worth knowing:**

- **`PNR`:** The child's own personnummer.
- **`LEVENDE_ELLER_DOEDFOEDT`:** Value codes not given by DST's page - see the register-level note on unconfirmed code values.
