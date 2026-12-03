<!-- Generated from schema/registers/akm.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of AKM on one page](registers/akm.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| **`pnr`** | Personal identifier | character | join key |  |
| `socio13` | Socioeconomic classification, 2013 version | integer | code | 1991 to 2024 |
| `socio02` | Socioeconomic classification, 2002 version | integer | code | 2002 to 2013 |
| `socio` | Socioeconomic classification, 1994-2001 version | integer | code | 1994 to 2001 |
| `socio_gl` | Socioeconomic classification, 1976-1990 version | integer | code | 1976 to 1990 |
| `year` | Register year | integer | date |  |

<details>
<summary>All other columns (41)</summary>

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `beskst13` | Main source of income | integer | code | 1991 to 2024 |
| `disco08_alle_indk_13` | Occupation code, DISCO-08 | character | code | 2010 to 2024 |
| `nace_db07_13` | Industry, DB07 | character | code | 2007 to 2024 |
| `alder_ult_ink` | Age at 31 December | integer | value | 1991 to 2024 |
| `ant_ansat_arbsted` | Number of employees at the main workplace | numeric | value | 2006 to 2013 |
| `ant_ansat_arbsted_13` | Number of employees at the main workplace, 2013 definition | numeric | value | 2010 to 2024 |
| `ant_ansat_senr` | Number of employees in the main employment (by SE number) | numeric | value | 1976 to 2005 |
| `atpsum2` | Employment measure based on ATP contributions | numeric | value | 1976 to 2010 |
| `beskst` | Employment status, 1980-2001 | numeric | code | 1976 to 2001 |
| `beskst02` | Employment status, from 2002 | numeric | code | 2002 to 2013 |
| `branche_77` | Danish industry code 1977, 1977-1993 | character | code | 1980 to 1999 |
| `brchi` | Industry code for owner | character | code | 1976 to 2002 |
| `brchl` | Industry code for employee | character | code | 1976 to 1999 |
| `cprtjek` | CPR check | character | code | 1991 to 2024 |
| `cprtype` | CPR type | character | code | 1991 to 2024 |
| `disco08_alle_indk` | Occupation code (DISCO-08), from 2010 | character | code | 2010 to 2013 |
| `disco08_loen_indk` | Occupation code (DISCO-08) for main employee job in the year | character | code | 2010 to 2024 |
| `disco08_sel_indk` | Occupation code (DISCO-08) for self-employment | character | code | 2010 to 2024 |
| `discoalle_indk` | Occupation code (DISCO), 1991-2009 | character | code | 1993 to 2009 |
| `discoloen_indk` | Occupation code (DISCO) for main employee job in the year | character | code | 1991 to 2009 |
| `discosel_indk` | Occupation code (DISCO) for self-employment | character | code | 1991 to 2009 |
| `discotyp` | Source of the employee's DISCO code | character | code | 1991 to 2024 |
| `disco_alle_indk_13` | Occupation code (DISCO), 1991-2009, 2013 definition | character | code | 1991 to 2009 |
| `funk_timeant` | Total hours worked in the year | numeric | value | 2008 to 2024 |
| `nace` | Industry of main employment, 1992-2007 | character | code | 1992 to 2007 |
| `nacea` | Industry grouping of the workplace, 1993-2007 | character | code | 1992 to 2007 |
| `nacea_db07` | Industry grouping of the workplace (DB07), from 2007 | character | code | 2007 to 2024 |
| `nacei` | Industry code of the business of the self-employed or assisting spouse, 1993-2007 | character | code | 1993 to 2007 |
| `nacei_db07` | Industry grouping for owner (self-employed or assisting spouse, DB07), from 2007 | character | code | 2007 to 2024 |
| `nace_13` | Industry of main employment, 1993-2007, 2013 definition | character | code | 1993 to 2007 |
| `nace_db07` | Industry of main employment (DB07), 2008-2013 | character | code | 2007 to 2013 |
| `nystgr` | Occupational grouping, 1980-1995 | character | code | 1980 to 1999 |
| `omfang` | Extent of tax liability | character | code | 1991 to 2024 |
| `senr` | SE number (business identifier) | character | code | 1985 to 2002 |
| `senri` | SE number of the business the person owns | character | code | 1985 to 2002 |
| `senrl` | SE number of the employer | character | code | 1985 to 1998 |
| `typ` | Job type | character | code | 1980 to 1999 |
| `version` | Module data version | character | code | 1991 to 2024 |
| `virkf` | Ownership type of the workplace with the highest earnings | numeric | value | 2001 to 2013 |
| `virkfa` | Ownership type of the workplace with the highest wage income or hours | numeric | value | 2001 to 2024 |
| `virkf_13` | Ownership type of the workplace with the highest earnings, 2013 definition | numeric | value | 2001 to 2024 |

- **`beskst13`:** A different question from socio13: where the money came from, rather than what the person's labour market position was. A source does now exist (https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/ dokumentation-af-data/hoejkvalitetsvariable/ Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST13, checked 2026-09-09), a large classification with its own PDF supplement for edge cases, linked rather than transcribed. beskst13 differs from beskst02 in named ways (net rather than gross income for the self-employed, price-adjusted thresholds), which DST calls a difference rather than a break: see `beskst02`'s reader_note for the sharper break, between beskst02 and the older `beskst`.
- **`disco08_alle_indk_13`:** Occupation, not socioeconomic position. DISCO-08 only starts in 2010; 1991-2009 uses the older disco_alle_indk_13 with a different code set, so an occupation series across 2010 is not continuous.
- **`nace_db07_13`:** Industry classification from 2007. The pre-2007 series uses nace_13, which is a different classification rather than a renamed one.
- **`alder_ult_ink`:** Age at the end of the year, not at your index date. Recompute from a birth date if the exact age matters.
- **`beskst`:** Not comparable with beskst02, in DST's own words, not just a difference of degree. Source: https://www.dst.dk/da/TilSalg/data-til-forskning/ generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/ Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST02 (checked 2026-09-09). People with an unemployment share over 50 percent, and people on efterløn (early retirement pay), get their own codes under beskst02 that beskst does not have, and the rules for who counts as self-employed also changed. A study spanning 2001-2002 should not treat this as a relabelled continuation of the same variable.
- **`beskst02`:** Not comparable with beskst (see beskst's own reader_note): DST states this directly, not just a difference of degree. Comparable with beskst13 with named exceptions (net vs gross self-employment income, price adjustment); see beskst13's reader_note.
- **`branche_77`:** DST flags a data break both within this variable and across variables. The five-digit 1977 industry classification was replaced by the six-digit NACE code in 1993; for 1994-1996 DST derives this code from NACE, so those years are a translation rather than an original coding. Use nace from 1992.
- **`discoalle_indk`:** DST flags a data break both within this variable and across variables. For employees the code comes from the workplace with the highest pay in 1991-2008, but from the workplace with the most hours from 2009. The code has four digits in 1991-2002 and six from 2003, where the last two digits subdivide the four-digit code. Replaced by disco08_alle_indk in 2010.
- **`discotyp`:** Where the occupation code came from, including whether it was imputed. DST flags a data break within this variable: job titles stopped being used for imputation in 2000, merged unemployment funds could no longer be used from 2003, and corrected company identification in 2014 moved many people to a different source. Worth checking before treating an occupation as observed.
- **`disco_alle_indk_13`:** DST flags a data break within this variable. The workplace it is taken from changes in 2009 (highest pay before, most hours from then), and the code has 1-4 significant digits in 1991-2002 and six digits from 2003. DST advises care when comparing over time on more than the first one or two digits. From 2010 the series continues as disco08_alle_indk_13, on a different code set.
- **`nace`:** DST flags a data break both within this variable and across variables. It uses Danish industry code 1993 for 1992-2002 and code 2003 for 2003-2007, and is replaced by nace_db07 from 2008. Blank, 0, 000000 and 999999 mean no employment in the year or no code found, and before 2003 the code is set only for people whose main income is from work, so DST says a comparison across 2003 can only be made for those people.
- **`nace_13`:** DST flags a data break both within this variable and across variables. It uses Danish industry code 1993 for 1993-2002 and code 2003 for 2003-2007. Before 2003 it is set only for people whose main income is from work (socio13 below 140); from 2003 also for people with a job whose main income is a pension or a transfer. Continued by nace_db07_13.
- **`nace_db07`:** DST flags a data break across variables: this replaces nace on a new classification (DB07), so codes do not carry across the 2007/2008 boundary. For 2007 DST imputed the values.
- **`nystgr`:** DST flags a data break both within this variable and across variables, and says its quality falls after 1990, because the job title in CPR was only updated when a person moved and reported a change. For employees the code was set from different sources before 1993 and in 1993-1995.
- **`omfang`:** DST flags a data break within this variable: before 2010 the set of values depends on who was in the tax authority's final assessment register that year. Code 1 is the population DST publishes on (at least 15 at year end, fully taxable all year, resident in Denmark at the start and end of the year). Code 5 (dead and not assessed) exists only from 2002; before that those people have code 2.

</details>

*No published source gives a data type for 46 of these 47 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (11)</summary>

<details class="rg-sys">
<summary><code>socio13</code> Socioøkonomisk klassifikation (SOCIO13), 31 codes</summary>

::: {.rg-values}

`11`
:   Selvstændige

`110`
:   Selvstændige

`111`
:   Selvstændige erhvervsdrivende med 10 eller flere ansatte

`112`
:   Selvstændige erhvervsdrivende med 5-9 ansatte

`113`
:   Selvstændige erhvervsdrivende med 1-4 ansatte

`114`
:   Selvstændige erhvervsdrivende uden ansatte

`12`
:   Medarbejdende ægtefælle

`120`
:   Medarbejdende ægtefælle

`13`
:   Lønmodtagere

`131`
:   Lønmodtagere med ledelsesarbejde

`132`
:   Lønmodtager i arbejde der forudsætter færdigheder på højeste niveau

`133`
:   Lønmodtager i arbejde der forudsætter færdigheder på mellemniveau

`134`
:   Lønmodtager i arbejde der forudsætter færdigheder på grundniveau

`135`
:   Andre lønmodtagere

`139`
:   Lønmodtager uden nærmere angivelse

`21`
:   Arbejdsløs mindst halvdelen af året

`210`
:   Arbejdsløse mindst halvdelen af året

`22`
:   Sygedagpenge, orlov mv.

`220`
:   Modtager af sygedagpenge, uddannelsesgodtgørelse, orlovsydelser mv.

`31`
:   Uddannelsessøgende

`310`
:   Under uddannelse, inkl. skoleelever på min. 15 år

`32`
:   Pensionist/efterløn

`321`
:   Førtidspensionister

`322`
:   Folkepensionister

`323`
:   Efterlønsmodtagere mv.

`33`
:   Kontanthjælp

`330`
:   Kontanthjælpsmodtagere

`41`
:   Andre

`410`
:   Andre

`42`
:   Børn

`420`
:   Børn under 15 år, ultimo året

:::

</details>

<details class="rg-sys">
<summary><code>beskst02</code> Beskaeftigelsesstatus, 2002 onwards (AKM/Indkomst), 13 codes</summary>

::: {.rg-values}

`01`
:   Selvstændig

`02`
:   Medarbejdende ægtefælle

`03`
:   Lønmodtager og ejer af virksomhed

`04`
:   Lønmodtager

`05`
:   Lønmodtager med understøttelse

`06`
:   Pensionist og ejer af virksomhed

`07`
:   Pensionist

`08`
:   Øvrige

`09`
:   Efterlønsmodtager

`10`
:   Arbejdsløs mindst halvdelen af året (nettoledighed)

`11`
:   Modtager af dagpenge (aktivering og lign., sygdom, barsel og orlov)

`12`
:   Kontanthjælpsmodtager

`99`
:   Ikke i AKM

:::

</details>

<details class="rg-sys">
<summary><code>disco08</code> DISCO-08 fagklassifikation (occupation), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/disco08)

</details>

<details class="rg-sys">
<summary><code>nace_db07</code> DB07 brancheklassifikation (industry, NACE Rev.2), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/db07)

</details>

<details class="rg-sys">
<summary><code>beskst</code> Beskaeftigelsesstatus, 1976-2001 (AKM/Indkomst), 9 codes</summary>

::: {.rg-values}

`01`
:   Selvstændig

`02`
:   Medarbejd.

`03`
:   Lønmodt. m. virksom.

`04`
:   Lønmodtager

`05`
:   Lønmodtager med understøt.

`06`
:   Pensionist m. virksom.

`07`
:   Pensionist

`08`
:   Øvrige

`99`
:   Ikke i AKM

:::

</details>

<details class="rg-sys">
<summary><code>branche_77</code> Dansk branchekode, 1977-1993 (AKM), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BRANCHE-77)

</details>

<details class="rg-sys">
<summary><code>disco_old</code> DISCO fagklassifikation, foer 2010, not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/DISCOALLE-INDK)

</details>

<details class="rg-sys">
<summary><code>discotyp</code> Kilde til DISCO-koden (AKM), 11 codes</summary>

::: {.rg-values}

`0`
:   Uoplyst

`1`
:   Stat

`2`
:   Kommune

`3`
:   A-kasse

`4`
:   Privat virksomhed, mindst 10 ansatte

`5`
:   CPR (1991-1999)

`6`
:   Foregående år, samme arbejdsgiver og arbejdssted (2004-)

`7`
:   Uddannelse igangværende

`8`
:   A-kasse og branchekode

`9`
:   Uddannelse afsluttet + branche

`10`
:   Danmarks Statistiks e-indkomstregister

:::

</details>

<details class="rg-sys">
<summary><code>nace_old</code> NACE brancheklassifikation, foer DB07 (2007), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NACE)

</details>

<details class="rg-sys">
<summary><code>nystgr</code> Stillingsgruppering, 1980-1995 (AKM), not listed</summary>

Not listed here - see [DST's classification](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR)

</details>

<details class="rg-sys">
<summary><code>omfang</code> Omfang af skattepligt (AKM/Indkomst), 7 codes</summary>

::: {.rg-values}

`0`
:   Børn under 15 år og uden indkomst og formue (1998-2001)

`1`
:   Fuldt skattepligtig og har bopæl både primo og ultimo året

`2`
:   Har ikke boet i Danmark hele året, eller er død i løbet af året

`3`
:   Findes i oplysningsseddelregisteret men ikke i slutligningsregisteret (fra 2002)

`4`
:   Personer under 15 år uden indkomst, samt personer der ikke er skattepligtige

`5`
:   Er død (bobehandlingskode) og ingen indkomst i slutligningsregisteret

`6`
:   Indkomst usandsynlig for mindst en person i familien, kan ikke rettes konsistent

:::

</details>

- **`socio13`:** Two codes are easy to misread. `410` is **Andre** (other), not unemployed: the unemployed are `210`. And `420` is **children under 15**, a known category rather than a missing value, so it appearing in an adult cohort means the index date is wrong rather than the data being incomplete.
- **`beskst02`:** Not comparable with beskst (see beskst's own reader_note): DST states this directly, not just a difference of degree. Comparable with beskst13 with named exceptions: self-employment income is measured net of capital income in beskst13 rather than gross, and beskst13's amount thresholds are price-adjusted where beskst02's are not. A study spanning both should read DST's own change note before treating them as one continuous series.
- **`disco08`:** The AKM columns do not draw purely from this file. Checked against disco08_alle_indk's own value list on DST's high-quality variable page: only 564 of its 790 distinct codes appear in this CSV's 564 level-5 codes. disco_typ (see discotyp.yaml) explains why: the occupation code for a given person-year can come from several source registers of varying vintage and quality, including imputation, so a study will see codes this file's current edition does not carry. Do not treat a code missing from this CSV as an error in the data before checking discotyp.
- **`nace_db07`:** Two things to check before using this as a lookup. First, format: this file writes the detailed code with dots (01.11.00); nace_db07 and nace_db07_13 hold it without them (011100). Second, coverage: checked against nace_db07's own value list on DST's high-quality variable page, only 490 of its 743 distinct codes match this file's 738 level-2 codes even after stripping dots. As with DISCO-08 (see disco08.yaml), the industry code for a given person-year can be sourced from more than one register, so a code absent from this CSV is not necessarily an error.
- **`beskst`:** Not comparable with beskst02, in DST's own words, not just a difference of degree: people with an unemployment share over 50 percent, and people on efterløn (early retirement pay), get their own codes under beskst02 that this code list does not have, and the rules for who counts as self-employed also changed. See beskst02's reader_note.
- **`branche_77`:** Superseded by NACE (see `nace`), which the AKM register also carries for overlapping years. A study reaching back before 1992 needs this code list; one starting later should prefer NACE or DB07 rather than reading a code DST had already retired.
- **`disco_old`:** Do not read a code here against DISCO-08's published list (disco08.yaml): the two classifications share the general numeric shape but DST revised the detail at the 2010 switch, and a code that means one occupation in DISCO-08 is not guaranteed to mean the same thing, or to exist at all, in the pre-2010 scheme.
- **`discotyp`:** A different question from the DISCO occupation code itself: this says where that code came from, not what the job was. DST's own page states that DISCO code quality is best when discotyp is 1, 2, 4 or 10, and that the remaining codes mean the DISCO code was set by imputation.
- **`nace_old`:** Do not read a code here against DB07/NACE Rev.2's published list (nace_db07.yaml): the 2007-2008 revision changed the code structure, and a code that means one industry under DB07 is not guaranteed to mean the same thing, or to exist at all, under this older scheme.
- **`nystgr`:** Retired in 1995 and replaced by DISCO. A code's meaning can shift within the window a study covers: DST's own page notes that code 5100 changed meaning in 1992 (the group it now names used code 5500 before that year), so a series spanning 1992 needs the year-by-year note on the source page, not just the current label.
- **`omfang`:** Code 2 changed meaning at the 2002 boundary: before 2002 (and again 2002-2009) it also absorbed children under 15 with no income or wealth, a group that codes 0 and 4 cover separately in other years. Code 5 (died, not settled) only exists from 2002; before that, a death with no settled income was coded 2 instead. DST does not publish exact boundary dates for this drift the way it does for codes 0 and 3 (see above), so treat "2002" as DST's own rounding, not a verified cutover date. DST's own publications and statistikbanktabeller are restricted to omfang=1: an analysis that does not filter on it silently includes partial-year residents, the newly dead, and unsettled records alongside ordinary full-year taxpayers.

Where these values come from:

- **`socio13`:** [DST's SOCIO classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/socio) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/007fb11c-4b35-4c7a-ad2d-f0a2cb0155c0csv_da)).
- **`beskst02`:** [DST high-quality variable documentation: BESKST02](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST02).
- **`disco08`:** [DST's DISCO-08 classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/disco08) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/27573556-f064-4660-946b-53ab7938ee2bcsv_da)).
- **`nace_db07`:** [DST's DB07 classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/db07) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5ccbf808-48a1-48ce-86b3-749115087feccsv_da)).
- **`beskst`:** [DST high-quality variable documentation: BESKST](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST).
- **`branche_77`:** [DST high-quality variable documentation: BRANCHE-77](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BRANCHE-77).
- **`disco_old`:** [DST high-quality variable documentation: DISCOALLE_INDK](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/DISCOALLE-INDK).
- **`discotyp`:** [DST high-quality variable documentation: DISCOTYP](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/DISCOTYP).
- **`nace_old`:** [DST high-quality variable documentation: NACE](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NACE).
- **`nystgr`:** [DST high-quality variable documentation: NYSTGR](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR).
- **`omfang`:** [DST high-quality variable documentation: OMFANG](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/personindkomster/omfang).

</details>

**Worth knowing:**

- **`socio13`:** This is the version to use. It runs from 1991, so it reaches back further than its name suggests and covers the periods of the three older versions as well.
- **`socio02`:** Uses socio13's lookup, but the two do not fully agree. Checked 2026-09-09 against DST's own value tables (https://www.dst.dk/da/TilSalg/ data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/ Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/SOCIO02): code 111 here is "10 or more employees", the same boundary socio13 uses, so socio02 and socio13 read together safely. `socio` (the 1994-2001 predecessor) is the one that disagrees: see its own reader_note.
- **`socio`:** Uses socio13's lookup, but the two do not agree on code 111. Checked 2026-09-09 against DST's own value tables (https://www.dst.dk/da/TilSalg/ data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/ Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/SOCIO): here, 111 is "selvstaendig med 50 eller flere ansatte" (self-employed, 50+ employees). In socio02 and socio13, the same code 111 is "10 eller flere ansatte" (10+ employees). The size boundary moved and the code did not change, so a self-employed person with, say, 20 employees is 111 in one era and a different code in the other, with nothing in the data to flag the switch.
- **`year`:** Not a DST variable. It comes from fastreg's parquet conversion, which concatenates the yearly deliveries, so it exists in the data you read but not in DST's own documentation of this register.
