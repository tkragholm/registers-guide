<!-- Generated from schema/registers/mfr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of MFR on one page](registers/mfr.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `alder_moder` | Mother's age | numeric | value |  |
| `bmi_moder` | Mother's BMI | numeric | value | 2003 to 2018 |
| **`cpr_barn`** | Child's CPR number | character | join key |  |
| **`cpr_moder`** | Mother's CPR number | character | join key |  |
| `flerfoldsfoedsel_beregnet` | Child's order in a multiple birth (derived) | character | code |  |
| `gestationsalder_dage` | Gestational age in days | numeric | value |  |
| `hoejde_moder` | Mother's height (cm) | numeric | value | 2003 to 2018 |
| `laengde_barn` | Child's length (cm) | character | code |  |
| `paritet` | Parity: completed pregnancies including stillbirths, counting this birth | numeric | value |  |
| `rygerstatus_moder` | Mother's smoking status in pregnancy | character | code |  |
| `vaegt_barn` | Child's weight (grams) | numeric | value |  |
| `vaegt_moder` | Mother's weight | numeric | value | 2003 to 2018 |

<details>
<summary>All other columns (79)</summary>

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `abdominalomfang` | Child's abdominal circumference (cm) | numeric | value |  |
| `abruptio` | Placental abruption (ICD-10 code) | character | code |  |
| `afdeling` | Hospital department | character | code |  |
| `alderveddoed_dage_barn` | Child's age at death (days) | numeric | value |  |
| `alder_fader` | Father's age | numeric | value |  |
| `amnioinfusion` | Amnioinfusion during birth (SKS procedure code) | character | code | 1998 to 2018 |
| `amnitomi_under_foedsel_hsp` | Amniotomy (SKS procedure code, or 1 = performed) | character | code |  |
| `andensutur` | Other suture after birth (SKS procedure code) | character | code |  |
| `apgarscore_efter5minutter` | Apgar score at 5 minutes (0-10, 99 = unknown) | numeric | value |  |
| `barnslevendenr_flerfoldfoedsel` | Live-born number in a multiple birth | numeric | value |  |
| `barnsnummer_flerfoldsfoedsel` | Number in a multiple birth | numeric | value |  |
| `besoeghosjordemoder` | Number of midwife visits during pregnancy | character | code |  |
| `besoeghoslaege` | Number of GP visits during pregnancy | character | code |  |
| `besoeghosspeciallaege` | Number of specialist visits during pregnancy | character | code |  |
| `bopaelskommune_moder` | Mother's municipality of residence | character | code |  |
| `cpapbeh_neonatalafdeling` | Admitted to neonatal unit and given CPAP (SKS treatment code) | character | code | 2000 to 2018 |
| **`cpr_fader`** | Father's CPR number | character | join key |  |
| `disproportio` | Disproportion (obstructed labour from abnormal pelvis, ICD-10 code) | character | code |  |
| `doedsdato_barn` | Child's date of death | date | date |  |
| `doedsdato_moder` | Mother's date of death | date | date |  |
| `epiduralblokade` | Epidural block (SKS treatment or anaesthesia code) | character | code | 2000 to 2018 |
| `episiotomi` | Episiotomy (SKS procedure code, or 1 = performed) | character | code |  |
| `fastsiddendemoderkage` | Retained placenta and membranes without bleeding (ICD-10 code) | character | code |  |
| `flerfoldsgraviditet` | Multiple pregnancy diagnosis (ICD-10 code) | character | code |  |
| `foedested` | Place of birth (SKS code) | character | code |  |
| `foedselsaar` | Year of birth | character | code |  |
| `foedselsdato` | Child's date of birth | date | date |  |
| `foedselsdiagnose_moder` | Mother's birth diagnosis | character | code |  |
| `foedselsloebenummer` | Birth serial number | numeric | value |  |
| `foedselstime` | Hour of birth | character | code |  |
| `fosterpraesentation` | Fetal presentation (DUP codes) | character | code |  |
| `hjemmebesoeg` | Home visit | character | code | 2003 to 2018 |
| `hovedomfang` | Child's head circumference | numeric | value |  |
| `intrauterin_asfyxi` | Intrauterine asphyxia, threatened fetal hypoxia (SKS diagnosis code) | character | code |  |
| `intrauterin_palpation` | Manual exploration of the uterus after birth (SKS procedure code) | character | code |  |
| `kejsersnit_modersoenske` | Caesarean section at the mother's request | character | code | 2002 to 2018 |
| `koen_barn` | Child's sex | character | code |  |
| `levende_eller_doedfoedt` | Live birth or stillbirth | character | code |  |
| `markoer_accreta` | Marker: Placenta accreta | character | code |  |
| `markoer_anaestesi_til_operation` | Marker: Anaesthesia for surgery | character | code | 2000 to 2018 |
| `markoer_andre_foedselskomplikati` | Marker: Other birth complications | character | code |  |
| `markoer_b_misdannelse` | Marker: Malformation in the child | character | code |  |
| `markoer_cardiomyopati` | Marker: Cardiomyopathy | character | code |  |
| `markoer_graviditetskomplikatio` | Marker: Pregnancy complications | character | code |  |
| `markoer_haemoperitoneum` | Marker: Haemoperitoneum | character | code |  |
| `markoer_hjemmefoedsel_beregnet` | Marker: Home birth (derived) | character | code |  |
| `markoer_igangsaettelse` | Marker: Induction of labour | character | code |  |
| `markoer_infektioner` | Marker: Infections | character | code |  |
| `markoer_kejsersnit` | Marker: Caesarean section | character | code |  |
| `markoer_medicinske_sygdomme` | Marker: Medical conditions | character | code |  |
| `markoer_navlesnorsblod_analyse` | Marker: Umbilical cord blood analysis | character | code | 2003 to 2018 |
| `markoer_perineal_bristning` | Marker: Perineal tear | character | code |  |
| `markoer_post_partum_bloedning` | Marker: Postpartum haemorrhage | character | code |  |
| `markoer_ruptur` | Marker: Uterine rupture | character | code |  |
| `markoer_smertelindring` | Marker: Pain relief | character | code | 1999 to 2018 |
| `markoer_ultralyd` | Marker: Ultrasound | character | code | 1999 to 2018 |
| `markoer_vestimulation` | Marker: Labour stimulation | character | code | 1999 to 2018 |
| `markoer_ydre_vending` | Marker: External cephalic version | character | code |  |
| `navlesnorsfremfald` | Umbilical cord prolapse (SKS diagnosis code) | character | code |  |
| `pk_mfr` | Primary key, joins to fk_mfr in the satellite tables | character | code |  |
| `placentavaegt` | Placental weight (grams) | numeric | value |  |
| `polyhydramnios` | Polyhydramnios (SKS diagnosis code) | character | code |  |
| `pprom` | Preterm prelabour rupture of membranes (ICD-10 code) | character | code |  |
| `praevia` | Placenta praevia (ICD-10 code) | character | code |  |
| `prom` | Prelabour rupture of membranes (ICD-10 code) | character | code |  |
| `respiratorbeh_neonatalafdeling` | Admitted to neonatal unit and given ventilator treatment (1 = yes) | character | code | 2000 to 2018 |
| `sengedage_beregnet_barn` | Child's bed days for the birth admission (derived) | numeric | value |  |
| `sengedage_beregnet_moder` | Mother's bed days for the birth admission (derived) | numeric | value |  |
| `sengedage_neonatalafdeling_barn` | Bed days in a neonatal unit, if transferred | numeric | value |  |
| `sepsis_barn` | Sepsis in the child (ICD-10 code) | character | code |  |
| `skalp_blodproeve` | Fetal scalp blood sampling, scalp pH (SKS treatment code) | character | code | 2000 to 2018 |
| `suturcollum` | Suture of the cervix after birth (SKS procedure code) | character | code |  |
| `sygehus` | Hospital code | character | code |  |
| `tang_forloesning` | Forceps delivery (SKS procedure code) | character | code |  |
| `tegn_paa_asphyxi` | Signs of asphyxia (ICD-10 code) | character | code |  |
| `tidligerefoedsler_i_danmark` | Number of previous births in Denmark | character | code |  |
| `tidligerekejsersnit_i_danmark` | Number of previous caesarean sections in Denmark | character | code |  |
| `tidligerespontaneaborter` | Number of previous spontaneous abortions | character | code |  |
| `vakuumekstraktion` | Vacuum extraction (SKS procedure code) | character | code |  |

- **`cpapbeh_neonatalafdeling`:** DST's variable list gives this column from 2000, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2001. Check the first years in your own data before relying on them.
- **`levende_eller_doedfoedt`:** DST gives no values for this column. DST also delivers a separate stillbirth dataset, mfrdfoed, with the key FK_MFR. DST's documentation does not say whether stillborn children have rows in this table: count the values in your own delivery.
- **`markoer_accreta`:** A flag only - the actual SKS-coded placenta accreta finding is in a separate dataset, mfraccre (see mfraccre.yaml), joined via FK_MFR.
- **`markoer_anaestesi_til_operation`:** A flag only - the actual SKS-coded anaesthesia for an operation finding is in a separate dataset, mfranaes (see mfranaes.yaml), joined via FK_MFR.
- **`markoer_andre_foedselskomplikati`:** A flag only - the actual SKS-coded other birth complications not covered by the more specific sub-cuts finding is in a separate dataset, mfrakmpl (see mfrakmpl.yaml), joined via FK_MFR.
- **`markoer_b_misdannelse`:** A flag only - the actual SKS-coded congenital malformation finding is in a separate dataset, mfrmisda (see mfrmisda.yaml), joined via FK_MFR.
- **`markoer_cardiomyopati`:** A flag only - the actual SKS-coded cardiomyopathy finding is in a separate dataset, mfrcardi (see mfrcardi.yaml), joined via FK_MFR.
- **`markoer_graviditetskomplikatio`:** A flag only - the actual SKS-coded pregnancy complications finding is in a separate dataset, mfrgkmpl (see mfrgkmpl.yaml), joined via FK_MFR.
- **`markoer_haemoperitoneum`:** A flag only - the actual SKS-coded haemoperitoneum finding is in a separate dataset, mfrhaemo (see mfrhaemo.yaml), joined via FK_MFR.
- **`markoer_hjemmefoedsel_beregnet`:** A flag only - the actual SKS-coded home births finding is in a separate dataset, mfrhjmfo (see mfrhjmfo.yaml), joined via FK_MFR. DST's variable list gives this column from 1997, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2000. Check the first years in your own data before relying on them.
- **`markoer_igangsaettelse`:** A flag only - the actual SKS-coded labour induction finding is in a separate dataset, mfrigang (see mfrigang.yaml), joined via FK_MFR.
- **`markoer_infektioner`:** A flag only - the actual SKS-coded infections finding is in a separate dataset, mfrinfek (see mfrinfek.yaml), joined via FK_MFR.
- **`markoer_kejsersnit`:** A flag only - the actual SKS-coded caesarean section finding is in a separate dataset, mfrkjsnt (see mfrkjsnt.yaml), joined via FK_MFR.
- **`markoer_medicinske_sygdomme`:** A flag only - the actual SKS-coded medical conditions finding is in a separate dataset, mfrmedsg (see mfrmedsg.yaml), joined via FK_MFR.
- **`markoer_navlesnorsblod_analyse`:** A flag only - the actual SKS-coded umbilical cord blood analysis, with the actual pH/base excess values finding is in a separate dataset, mfrnvlan (see mfrnvlan.yaml), joined via FK_MFR. Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives this as valid from 1998, while DST's variable list starts it in 2003, so DST may not deliver the years 1998-2002.
- **`markoer_perineal_bristning`:** A flag only - the actual SKS-coded perineal tears finding is in a separate dataset, mfrbrist (see mfrbrist.yaml), joined via FK_MFR.
- **`markoer_post_partum_bloedning`:** A flag only - the actual SKS-coded postpartum blood loss, with the actual measured amount finding is in a separate dataset, mfrblodm (see mfrblodm.yaml), joined via FK_MFR. DST's variable list gives this column from 1997, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2009. Check the first years in your own data before relying on them. The gap is twelve years, so a postpartum haemorrhage series built on this flag before 2009 is unlikely to mean what it means from 2009.
- **`markoer_ruptur`:** A flag only - the actual SKS-coded rupture finding is in a separate dataset, mfrruptu (see mfrruptu.yaml), joined via FK_MFR.
- **`markoer_smertelindring`:** A flag only - the actual SKS-coded pain relief finding is in a separate dataset, mfrsmlin (see mfrsmlin.yaml), joined via FK_MFR.
- **`markoer_ultralyd`:** A flag only - the actual SKS-coded ultrasound finding is in a separate dataset, mfrultra (see mfrultra.yaml), joined via FK_MFR.
- **`markoer_vestimulation`:** A flag only - the actual SKS-coded labour stimulation finding is in a separate dataset, mfrvestm (see mfrvestm.yaml), joined via FK_MFR.
- **`markoer_ydre_vending`:** A flag only - the actual SKS-coded external cephalic version finding is in a separate dataset, mfryvend (see mfryvend.yaml), joined via FK_MFR.
- **`respiratorbeh_neonatalafdeling`:** DST's variable list gives this column from 2000, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2001. Check the first years in your own data before relying on them.
- **`skalp_blodproeve`:** Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives this as valid from 1997, while DST's variable list starts it in 2000, so DST may not deliver the years 1997-1999.
- **`tidligerefoedsler_i_danmark`:** In Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) the descriptions of this column and tidligerekejsersnit_i_danmark are swapped (this one is described as previous caesarean sections). The labels here follow the column names. Check which is which in your data: previous caesareans cannot outnumber previous births.
- **`tidligerekejsersnit_i_danmark`:** In Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) the descriptions of this column and tidligerefoedsler_i_danmark are swapped (this one is described as previous births). The labels here follow the column names. Check which is which in your data: previous caesareans cannot outnumber previous births.

</details>

*No published source gives a data type for 91 of these 91 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `cpr_barn`.

**Joins to other registers:**

- `cpr_barn` joins to **BEF** (many-to-one).
- `cpr_moder` joins to **BEF** (many-to-one).
- `cpr_fader` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>mfr_rygerstatus</code> Rygerstatus moder (MFR 1997-2018, two-digit code), 9 codes</summary>

::: {.rg-values}

`00`
:   Moder ryger ikke

`10`
:   Moder ophørt med rygning i 1. trimester

`11`
:   Moder ophørt med rygning efter 1. trimester

`20`
:   Moder ryger op til 5 cigaretter dagligt

`21`
:   Moder ryger fra 6-10 cigaretter dagligt

`22`
:   Moder ryger fra 11-20 cigaretter dagligt

`23`
:   Moder ryger over 20 cigaretter dagligt

`29`
:   Moder ryger, mængde ikke oplyst

`99`
:   Moders rygestatus uoplyst

:::

</details>

- **`mfr_rygerstatus`:** Two kinds of missing, and R only sees one of them. 99 means the status was reported as unknown. An empty string ("") means nothing was recorded at all. is.na("") is FALSE, so empty strings pass every filter(!is.na(...)) and end up as their own category: convert them first with na_if(rygerstatus_moder, ""). Whether 99 and "" should be one missing category or two is a choice for the analysis.

Where these values come from:

- **`mfr_rygerstatus`:** [DSOG (Danish Society of Obstetrics and Gynaecology): kodeliste, April 2020](https://static1.squarespace.com/static/5467abcce4b056d72594db79/t/5ebe7e6216f2563dd8fa85fb/1589542505453/DSOG-kodeliste+april_2020-1.pdf).

</details>

**Worth knowing:**

- **`bmi_moder`:** Only from 2003, unlike most of the register, which starts in 1997.
- **`cpr_barn`:** The child's CPR number, which is how the register joins to every other register about the child.
- **`cpr_moder`:** The mother's CPR number. There is a row per child, so a mother of three appears three times.
- **`gestationsalder_dage`:** Gestational age in days, not weeks. Divide by 7 for the usual clinical scale.
- **`paritet`:** Parity. Counts previous births, so it is not the same as the number of children currently alive.
- **`rygerstatus_moder`:** A two-digit code (00, 10, 11, 20-23, 29, 99) without the DUT or RGAB prefix the same categories carry elsewhere, plus empty strings for nothing recorded. Convert those with na_if(rygerstatus_moder, "") before anything else: is.na("") is FALSE. This table starts in 1997, the year the nine categories were introduced. In 1991-1996 the Medical Birth Register recorded smoking only as smoker or non-smoker (Lindbo et al. 2022, doi:10.2147/CLEP.S368826), and those years are not in this table.
- **`vaegt_moder`:** Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives the unit as grams, but for an adult's weight that may be an error in the documentation; check the range in your data before converting.
