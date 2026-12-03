<!-- Generated from schema/registers/drg_kontakter.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of DRG_KONTAKTER on one page](registers/drg_kontakter.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `aktivitetsaar` | Activity year | integer | date |
| `dia01` | Action diagnosis | character | code |
| `drg` | DRG group after settlement rules | character | code |
| **`drgsghforlob_id`** | Hospital course identifier | character | join key |
| `drg_grouper` | DRG group from the grouper, for the single contact | character | code |
| **`id`** | Unique row identifier | character | join key |
| `indtidspunkt_drgkontakt` | Contact start | datetime | date |
| `liggedage` | Bed days the contact spans | integer | value |
| `pnr` | Personal identifier | character | identifier |
| `pris_drg` | DRG tariff of the contact's DRG group | numeric | value |
| `speciale` | Specialty of the responsible unit (from SOR) | character | code |
| `sygehus` | Hospital (SOR code) | character | code |
| `totalpris_drg` | Total price (price plus long-stay price) | numeric | value |
| `udtidspunkt_drgkontakt` | Contact end | datetime | date |

<details>
<summary>All other columns (136)</summary>

| Column | Label | Type | Role | Years |
| --- | --- | --- | --- | --- |
| `afslutningsmaade` | Mode of ending, from the course element | character | code |  |
| `alder_aar` | Age in years at contact start | integer | value |  |
| `alder_dage` | Age in days at contact start | integer | value |  |
| `betaler` | Payer (SKS code ALFB) at contact end | character | code |  |
| `betaler_kom` | Payer municipality | character | code |  |
| `betaler_region` | Payer region | character | code |  |
| `betalingsaftale` | Payment agreement (SKS code ALFA) at contact end | character | code |  |
| `bo_kom` | Municipality of residence at contact end | character | code |  |
| `bo_kom_source` | Source of the municipality of residence | character | code |  |
| `bo_region` | Region of residence | character | code |  |
| `cprtjek` | CPR check | character | code |  |
| `cprtype` | CPR type | character | code |  |
| `d90ua04` | Marker: responsible department belongs to other specialties | integer | code | 2021 to 2024 |
| `d90ua05` | Marker: payment agreement is research (ALFA6) | integer | code |  |
| `dia02` | Secondary diagnosis 1 | character | code |  |
| `dia03` | Secondary diagnosis 2 | character | code |  |
| `dia04` | Secondary diagnosis 3 | character | code |  |
| `dia05` | Secondary diagnosis 4 | character | code |  |
| `dia06` | Secondary diagnosis 5 | character | code |  |
| `dia07` | Secondary diagnosis 6 | character | code |  |
| `dia08` | Secondary diagnosis 7 | character | code |  |
| `dia09` | Secondary diagnosis 8 | character | code |  |
| `dia10` | Secondary diagnosis 9 | character | code | 2022 to 2025 |
| `dia11` | Secondary diagnosis 10 | character | code | 2022 to 2025 |
| `dia12` | Secondary diagnosis 11 | character | code | 2022 to 2025 |
| `dia13` | Secondary diagnosis 12 | character | code | 2022 to 2025 |
| `dia14` | Secondary diagnosis 13 | character | code | 2022 to 2025 |
| `dia15` | Secondary diagnosis 14 | character | code | 2022 to 2025 |
| `dia16` | Secondary diagnosis 15 | character | code | 2022 to 2025 |
| `dia17` | Secondary diagnosis 16 | character | code | 2022 to 2025 |
| `dia18` | Secondary diagnosis 17 | character | code | 2022 to 2025 |
| `dia19` | Secondary diagnosis 18 | character | code | 2022 to 2025 |
| `dia20` | Secondary diagnosis 19 | character | code | 2022 to 2025 |
| `drgkontakttype` | DRG contact type | integer | code |  |
| `drgsghforlob_nr` | Position of the contact within the hospital course | integer | value |  |
| `drgsghforlob_type` | Hospital course type | character | code |  |
| `drg_drgsghf` | DRG group of the hospital course the contact belongs to | character | code |  |
| `drg_forlobselement_enhed` | Responsible unit (SOR code) of the course element | character | code |  |
| `drg_kontakt_enhed` | Responsible unit (SOR code) of the contact | character | code |  |
| `forlob_vaerdi` | Reporting ID of the course in LPR3 source data | character | code |  |
| `forloebsprocedure` | Marker: contact built from a procedure without a contact | integer | code |  |
| `henvisendeinstans` | Referring institution (SOR code) | character | code |  |
| `henvisningsaarsag` | Referral reason | character | code |  |
| `henvisningsmaade` | Referral mode | character | code |  |
| `henvisningstidspunkt` | Referral received time | datetime | date |  |
| `ink1` | Internal code 1 | character | code |  |
| `ink2` | Internal code 2 | character | code |  |
| `ink3` | Internal code 3 | character | code | 2022 to 2025 |
| `ink4` | Internal code 4 | character | code | 2022 to 2025 |
| `ink5` | Internal code 5 | character | code | 2022 to 2025 |
| `ink6` | Internal code 6 | character | code | 2022 to 2025 |
| `koen` | Sex | character | code |  |
| `kontaktaarsag` | Contact reason | character | code |  |
| `kontaktdage` | Contact days | integer | value |  |
| `kontakttype` | Contact type | character | code |  |
| `kontakt_vaerdi` | Reporting ID of the LPR contact in LPR3 source data | character | code |  |
| `langliggerdage` | Long-stay days (days beyond the trim point) | integer | value |  |
| `langliggerpris` | Long-stay price (long-stay rate times long-stay days) | numeric | value |  |
| `mdc` | Major Diagnostic Category of the contact's action diagnosis | character | code |  |
| `prioritet` | Priority | character | code |  |
| `proc01` | Procedure 1 | character | code |  |
| `proc02` | Procedure 2 | character | code |  |
| `proc03` | Procedure 3 | character | code |  |
| `proc04` | Procedure 4 | character | code |  |
| `proc05` | Procedure 5 | character | code |  |
| `proc06` | Procedure 6 | character | code |  |
| `proc07` | Procedure 7 | character | code |  |
| `proc08` | Procedure 8 | character | code |  |
| `proc09` | Procedure 9 | character | code |  |
| `proc10` | Procedure 10 | character | code |  |
| `proc11` | Procedure 11 | character | code |  |
| `proc12` | Procedure 12 | character | code |  |
| `proc13` | Procedure 13 | character | code |  |
| `proc14` | Procedure 14 | character | code |  |
| `proc15` | Procedure 15 | character | code |  |
| `proc16` | Procedure 16 | character | code |  |
| `proc17` | Procedure 17 | character | code |  |
| `proc18` | Procedure 18 | character | code |  |
| `proc19` | Procedure 19 | character | code |  |
| `proc20` | Procedure 20 | character | code |  |
| `proc21` | Procedure 21 | character | code |  |
| `proc22` | Procedure 22 | character | code |  |
| `proc23` | Procedure 23 | character | code |  |
| `proc24` | Procedure 24 | character | code |  |
| `proc25` | Procedure 25 | character | code |  |
| `proc26` | Procedure 26 | character | code |  |
| `proc27` | Procedure 27 | character | code |  |
| `proc28` | Procedure 28 | character | code |  |
| `proc29` | Procedure 29 | character | code |  |
| `proc30` | Procedure 30 | character | code | 2022 to 2025 |
| `proc31` | Procedure 31 | character | code | 2022 to 2025 |
| `proc32` | Procedure 32 | character | code | 2022 to 2025 |
| `proc33` | Procedure 33 | character | code | 2022 to 2025 |
| `proc34` | Procedure 34 | character | code | 2022 to 2025 |
| `proc35` | Procedure 35 | character | code | 2022 to 2025 |
| `proc36` | Procedure 36 | character | code | 2022 to 2025 |
| `proc37` | Procedure 37 | character | code | 2022 to 2025 |
| `proc38` | Procedure 38 | character | code | 2022 to 2025 |
| `proc39` | Procedure 39 | character | code | 2022 to 2025 |
| `proc40` | Procedure 40 | character | code | 2022 to 2025 |
| `regel` | Grouping rule that produced the result | character | code |  |
| `rtc` | Grouper return code | integer | code |  |
| `specialiseringsniveau` | Specialisation level (SKS code ALFC) at contact end | character | code |  |
| `sygdomsforlob_id` | Disease course identifier | character | code |  |
| `sygehustype` | Hospital type | character | code |  |
| `sygehus_region` | Region of the hospital | character | code |  |
| `tdia01` | Additional code for the action diagnosis 1 | character | code |  |
| `tdia02` | Additional code for the action diagnosis 2 | character | code |  |
| `tdia03` | Additional code for the action diagnosis 3 | character | code |  |
| `tdia04` | Additional code for the action diagnosis 4 | character | code |  |
| `tdia05` | Additional code for the action diagnosis 5 | character | code |  |
| `tdia06` | Additional code for the action diagnosis 6 | character | code | 2022 to 2025 |
| `tdia07` | Additional code for the action diagnosis 7 | character | code | 2022 to 2025 |
| `tdia08` | Additional code for the action diagnosis 8 | character | code | 2022 to 2025 |
| `tdia09` | Additional code for the action diagnosis 9 | character | code | 2022 to 2025 |
| `tdia10` | Additional code for the action diagnosis 10 | character | code | 2022 to 2025 |
| `tdia11` | Additional code for the action diagnosis 11 | character | code | 2022 to 2025 |
| `tdia12` | Additional code for the action diagnosis 12 | character | code | 2022 to 2025 |
| `tdia13` | Additional code for the action diagnosis 13 | character | code | 2022 to 2025 |
| `tdia14` | Additional code for the action diagnosis 14 | character | code | 2022 to 2025 |
| `tproc01` | Additional code for procedures 1 | character | code |  |
| `tproc02` | Additional code for procedures 2 | character | code |  |
| `tproc03` | Additional code for procedures 3 | character | code |  |
| `tproc04` | Additional code for procedures 4 | character | code |  |
| `tproc05` | Additional code for procedures 5 | character | code |  |
| `tproc06` | Additional code for procedures 6 | character | code |  |
| `tproc07` | Additional code for procedures 7 | character | code |  |
| `tproc08` | Additional code for procedures 8 | character | code |  |
| `tproc09` | Additional code for procedures 9 | character | code |  |
| `tproc10` | Additional code for procedures 10 | character | code |  |
| `trimpunkt` | Trim point of the contact's DRG group | integer | value |  |
| `tungeste_drgkontakt` | Marker: heaviest contact in the hospital course | integer | code |  |
| `udfaldsgivende_kontakt` | Marker: contact whose action diagnosis decides the course | integer | code |  |
| `udtidspunkt_drgsghf` | End of the hospital course | datetime | date |  |
| `varighed_time` | Duration of the contact in whole hours | integer | value | 2022 to 2025 |
| `varighed_time_type` | Duration class of the contact | character | code | 2022 to 2025 |

- **`betaler`:** SDS: LPR3 holds the payer as a text field, but an SKS classification exists for it. The payment information in force when the contact ended is used.
- **`bo_kom`:** SDS: taken from the CPR register at contact end. If CPR is blank the municipality from LPR is used, then the country code from LPR, and otherwise `999` for unknown.
- **`bo_region`:** Region codes 1081 to 1085. Where the municipality cannot be linked to a region, a country code is used: 90 Greenland, 97 the Faroe Islands, 98 abroad, 99 residence unknown.
- **`d90ua04`:** DST's label: the marker is 1 if the home department belongs to other specialties than clinical or cross-cutting ones, otherwise 0. SDS's documentation for tariff system 2025 describes D90UA05 but not this marker. DST lists it for 2021 to 2024 in this file and for 2021 to 2023 in DRG_SGHFORLOB.
- **`d90ua05`:** SDS: set to 1 if the contact's payment agreement is ALFA6 ('forskning'), otherwise 0. DST lists the column for 2021 to 2023 and 2025 in this file, not for 2024.
- **`dia02`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia03`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia04`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia05`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia06`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia07`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia08`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia09`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia10`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia11`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia12`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia13`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia14`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia15`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia16`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia17`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia18`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia19`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`dia20`:** SDS: secondary diagnoses (type ALGA02) in the contact's diagnosis table. SDS notes that duplicates of SKS codes are not repeated in the contact table, so use the separate diagnosis tables to see exactly what went into the grouping.
- **`drgkontakttype`:** SDS: built from the LPR contact type and specialty. 1 diagnosis report, 2 procedure without contact, 3 virtual contact, 4 other specialties, 6 own courses, 7 death, 8 outreach contact, 9 other.
- **`drgsghforlob_nr`:** SDS: the order of the contacts in the course, sorted by start time, then contact type (descending), end time and `kontakt_vaerdi`. The first contact is number 1.
- **`drgsghforlob_type`:** SDS: HJERNE (brain death), PRAEHOSP (prehospital), HJERTE (cardiac death), BAF (paid by research funds) or DRG. If a contact fits several, the order of that list decides. Contacts only form a course with others of the same type.
- **`drg_drgsghf`:** By the name and DST's label: the course's final DRG group, repeated on each contact row. Do not add it to the contact's own price.
- **`drg_forlobselement_enhed`:** DST delivers the SOR codes in this column non-pseudonymised since 22 Jun 2025, so the format differs from files delivered before that date. SDS: the responsible unit (AnsvarligEnhed) from LPR, or the producer of the procedure if the contact is constructed.
- **`drg_kontakt_enhed`:** DST delivers the SOR codes in this column non-pseudonymised since 22 Jun 2025, so the format differs from files delivered before that date. SDS: the responsible unit (AnsvarligEnhed) from LPR, or the producer of the procedure if the contact is constructed.
- **`forloebsprocedure`:** SDS: 1 for DRG contacts made from procedures that belong to a course element but to no LPR contact. These are registered as no-show contacts, and a missing end time is set to start time plus one second.
- **`ink1`:** SDS: internal codes are made by Sundhedsdatastyrelsen for the grouping logic and are not part of the SKS classification. All types are included in the contact table.
- **`kontaktdage`:** SDS lists the number of contact days as an input to the grouper and does not define how it is counted in the documentation of tariff system 2025.
- **`kontakttype`:** SDS: ALCA00 physical attendance, ALCA01 outreach contact, ALCA03 virtual contact, ALCA10 death, ALCA20 diagnosis report. Blank for contacts built from procedures without a contact.
- **`langliggerdage`:** SDS: bed days beyond the DRG group's trim point, calculated as bed days minus trim point.
- **`proc01`:** SDS: procedure codes from the procedure table, up to 40 per contact, without duplicates of SKS codes. The separate procedure table shows exactly what went into the grouping.
- **`rtc`:** SDS: 0 grouping done, 1 action diagnosis missing, 2 sex missing, 3 sex does not fit the diagnosis, 4 too young for the diagnosis, 5 too old for the diagnosis, 7 rare or wrong combination of diagnosis and procedure, 9 other error.
- **`sygdomsforlob_id`:** SDS: a disease course is one or more course elements linked by references in LPR3. Hospital courses are not formed across disease courses.
- **`sygehustype`:** SDS: hos hospice, øvr other, prv private, off public.
- **`sygehus_region`:** SDS: region number from SOR for public hospitals and hospices, 1081 to 1085, and 9999 for others.
- **`tdia01`:** SDS: additional codes (tillægskoder) are included only for the action diagnosis (`dia01`).
- **`tproc01`:** SDS: additional codes for procedures, only those that matter in the grouping logic. Nothing shows which procedure a code belongs to.
- **`tungeste_drgkontakt`:** SDS: 1 for the contact that, grouped on its own, gives the highest DRG tariff in its course. Ties go to the highest `kontakt_vaerdi`.
- **`varighed_time`:** SDS: end time minus start time in whole hours, rounded down, 0 if under one hour. DST lists the column from 2022.
- **`varighed_time_type`:** SDS: kort if under 12 hours, lang if 12 hours or more. DST lists the column from 2022.

</details>

*No published source gives a data type for 150 of these 150 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `id`, `drgsghforlob_id`, `pnr`.

**Joins to other registers:**

- `drgsghforlob_id` joins to **DRG_SGHFORLOB** (many-to-one).
- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

<details class="rg-sys">
<summary><code>icd10_sks</code> ICD-10, Danish SKS form (D-prefixed), not listed</summary>

Not listed here - see [DST's classification](https://medinfo.dk/sks/brows.php)

</details>

<details class="rg-sys">
<summary><code>koen</code> Køn (sex), 3 codes</summary>

::: {.rg-values}

`1`
:   Mand

`2`
:   Kvinde

`9`
:   Uoplyst

:::

</details>

- **`icd10_sks`:** The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- **`koen`:** DST's classification KOEN_V1_1980 also defines `9` for not stated, which a delivery may not contain but a value set should. Sex is taken from the tenth digit of the CPR number: even is female, odd is male.

Where these values come from:

- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`koen`:** [DST's classification KOEN_V1_1980](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/koen) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e267e7c0-d998-4922-b2c4-6b44b15dd149csv_da)).

</details>

**Worth knowing:**

- **`aktivitetsaar`:** This is the year of the activity, not the year in the file name. DST names each yearly file after the tariff year ("Takståret") and says the table holds contacts "for det pågældende og de to foregående aktivitetsår, jf. variablen AKTIVITETSAAR". DST's first release (register history, 14 May 2024) was calculated from tariff system 2021, which holds activity years 2019 to 2021, and tariff system 2022, which holds 2020 to 2022. The same activity therefore appears in up to three yearly files, priced with a different tariff each time. Stacking the yearly files repeats activity. Choose the tariff year you want and filter on `aktivitetsaar`, or take each activity year from one file only. SDS defines the activity year as the year of the end time of the course's last contact, and includes only hospital courses that ended in the activity year ("Kun DRG-sygehusforløb, der er afsluttet i aktivitetsåret"). SDS's text for tariff system 2025 says the courses are formed from activity in the activity year "og de 3 forrige" but gives 2023 to 2025 as its example for DRG2025. SDS also writes that tariffs hold for one calendar year, "men i uddata grupperes typisk flere aktivitetsår, så årene kan sammenlignes i samme takstsystem". DST's dataset list shows the 2021 file with 113 variables and the later files with 149 to 150. The extra columns, for example `dia10` to `dia18`, `proc30` to `proc40`, `tdia06` to `tdia14` and `varighed_time`, are listed by DST from 2022 only. The 2021 file was re-run with the original variable names on 31 Oct 2025 and with a changed date format on 6 Feb 2026.
- **`dia01`:** SDS: the action diagnosis of the contact, from the diagnosis table where the type is ALGA01. Blank if the contact has no action diagnosis.
- **`drg`:** SDS: equals the grouper's DRG (`drg_grouper`) unless the research marker `d90ua05` is 1, in which case the settlement rule replaces the group and the price is set to zero.
- **`drgsghforlob_id`:** Points to `id` in DRG_SGHFORLOB: one hospital course holds one or more contacts, and a contact belongs to exactly one course (SDS section 6.1.1).
- **`id`:** SDS lists this as the unique ID of the contact table. DRG_SGHFORLOB has its own `id` for the course, so a join between the two tables goes through `drgsghforlob_id`, not through `id` on both sides.
- **`liggedage`:** SDS: end date minus start date, at least 1, in days.
- **`pnr`:** DST's name for the person key. SDS calls the same variable CPR and says it may be pseudonymised.
- **`pris_drg`:** A contact is grouped and priced on its own, so this is the tariff of the contact's own DRG group. The hospital course the contact belongs to is grouped again as a whole and carries its own price in DRG_SGHFORLOB. SDS's documentation does not describe the course price as the sum of its contacts' prices, so adding contact prices and course prices counts the same activity twice. Use one level. SDS gives no currency for the price columns, and tariffs hold for one calendar year, so prices from different tariff-year files are not comparable. The long-stay price is a separate column, and `totalpris_drg` is the sum of the two (SDS: "Pris + Langliggerpris").
- **`speciale`:** SDS's documentation says the DRG-grouped data hold only somatic activity ("Kun somatisk aktivitet", section 3.4.1.2), where psychiatric activity is defined by the SOR specialty of the responsible unit being 'psykiatri' or 'børne- og ungdomspsykiatri' (section 3.4.1.1). DST's register histories for the closed registers DRGPSYK_HEL and DRGPSYK_AMB give a different picture. The entries of 15 Jan 2024 say the registers were closed because tariffs for psychiatry are now included "sammen med takster for somatikken, i det nye DRG", and name DRG_KONTAKTER and DRG_SGHFORLOB as the new registers. The two statements are not reconciled here. Check the specialties in your own delivery before assuming that psychiatric contacts are present or absent.
- **`sygehus`:** SDS: the SOR code of the hospital (unit type hospital) above the responsible unit. It is used to form the hospital courses.
- **`totalpris_drg`:** A contact is grouped and priced on its own, so this is the tariff of the contact's own DRG group. The hospital course the contact belongs to is grouped again as a whole and carries its own price in DRG_SGHFORLOB. SDS's documentation does not describe the course price as the sum of its contacts' prices, so adding contact prices and course prices counts the same activity twice. Use one level. SDS gives no currency for the price columns, and tariffs hold for one calendar year, so prices from different tariff-year files are not comparable. The long-stay price is a separate column, and `totalpris_drg` is the sum of the two (SDS: "Pris + Langliggerpris").
