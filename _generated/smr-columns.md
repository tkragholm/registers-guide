<!-- Generated from schema/registers/smr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of SMR on one page](registers/smr.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `k_adm_id` | Administration identifier | character | identifier |
| `k_region_id` | Reporting region | character | code |
| `d_adm` | Administration time | datetime | date |
| **`v_cpr`** | Personal identifier | character | join key |
| `v_adm_dosis` | Dose given or dispensed | numeric | value |
| `c_atc` | ATC code | character | code |
| `c_slettet` | Deleted | integer | code |

<details>
<summary>All other columns (26)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `k_ord_id` | Order identifier | character | identifier |
| `c_sor` | Administering unit (SOR code) | character | code |
| `c_bruger_id` | Prescriber identifier | character | identifier |
| `d_ord_start` | Order start | datetime | date |
| `d_ord_slut` | Order end | datetime | date |
| `c_ord_type` | Order type | character | code |
| `c_indikation_kode` | Indication code | character | code |
| `v_indikation` | Indication text | character | value |
| `c_adm_vej` | Route of administration | character | code |
| `c_adm_type` | Given or dispensed | character | code |
| `c_kontakt_id` | LPR3 contact identifier | character | identifier |
| `c_forloeb_id` | LPR3 course identifier | character | identifier |
| `k_delelement_id` | Component identifier | character | identifier |
| `v_adm_dosis_enhed` | Dose unit | character | code |
| `c_varenummer` | Package number | character | code |
| `v_drugid` | Drug identifier | character | code |
| `v_laegemiddelnavn` | Drug name | character | value |
| `v_laegemiddelform` | Pharmaceutical form | character | value |
| `v_styrke_num` | Strength | numeric | value |
| `v_styrke_enhed` | Strength unit | character | code |
| `v_pakningsstoerrelse_num` | Package size | numeric | value |
| `v_pakningsstoerrelse_enhed` | Package size unit | character | code |
| `v_omkostning_srip` | Package purchase price | numeric | value |
| `d_omkostning_srip` | Price date | datetime | date |
| `d_aendret` | Changed | datetime | date |
| `d_oprettet` | Created | datetime | date |

- **`k_ord_id`:** One order (ordination) covers one or more administrations. New in reporting guide 2.0, so empty for a region still reporting under 1.x.
- **`c_sor`:** The unit that gave or dispensed the medicine, from the Sundhedsvæsenets Organisationsregister (SOR). Not always the unit responsible for the contact. Missing for Hovedstaden and Sjælland and partly for Nordjylland, which did not use SOR codes until March 2022.
- **`d_ord_slut`:** Syddanmark has many orders that were never ended, so an empty end does not mean the order is still running.
- **`c_ord_type`:** One of "efter skema", "engangs", "flergangsfast" or "flergangs-PN" (scheduled, single, fixed repeated, or as needed). Hovedstaden and Sjælland send "Ukendt" when the frequency was written as free text.
- **`c_indikation_kode`:** A code from the Danish Medicines Agency's LMS files, not a diagnosis code. Empty or "Ukendt" when the indication was free text, and empty for some cancer drugs given intravenously in outpatient care in Midtjylland.
- **`c_adm_vej`:** A code from the LMS11 file, such as OR (oral) or IV (intravenous). Can be empty, and Syddanmark used long text instead of the code until May 2022.
- **`c_adm_type`:** "Givet" (given to the patient) or "Udleveret" (dispensed for the patient to take home). Nordjylland reports dispensed medicine only from April 2025.
- **`c_kontakt_id`:** The identifier of the contact the region reported to LPR3. Missing for Hovedstaden and Sjælland and partly for Nordjylland. Whether it matches the contact identifier in your own LPR delivery is not stated, so check the match rate before relying on the link.
- **`c_forloeb_id`:** The identifier of the course element the region reported to LPR3, with the same gaps as `c_kontakt_id`.
- **`k_delelement_id`:** Each drug in a mixture has its own component. New in reporting guide 2.0.
- **`v_adm_dosis_enhed`:** Under reporting guide 2.0 the unit must be on SDS's national list of dose units. Before that each region used its own list, and in Hovedstaden and Sjælland the unit can be a rate or a concentration (mg/kg, mg/ml) rather than an amount.
- **`c_varenummer`:** Identifies a package of a medicine. Often found by an algorithm rather than scanned, and some regions record the product ordered rather than the one actually used, so do not read it as the exact product given.
- **`v_drugid`:** Identifies a product by strength, form and manufacturer, independent of package size. One drug identifier can have several package numbers.
- **`v_laegemiddelnavn`:** The trade name. Some regions add the strength for combination products, so the same drug can appear under more than one name.
- **`v_laegemiddelform`:** The declaration's heading spells it V_LAEGEMIDDELFORM and its overview table V_LAEGEMIDDEL_FORM. Check which one your delivery uses.
- **`v_styrke_num`:** -1 for combination products, so exclude negative values before any calculation with strength.
- **`v_pakningsstoerrelse_num`:** Midtjylland, Syddanmark and Nordjylland (until April 2025) reported whole numbers, so a small package size can appear as 0.
- **`v_omkostning_srip`:** The last recorded purchase price of one package, not the cost of the dose given. Not reported by Hovedstaden and Sjælland, and -1 in Syddanmark when no price was found.
- **`d_aendret`:** When the row last changed, including deletion. In some regions this is when the extract noticed the change, not when it happened.

</details>

*No published source gives a data type for 29 of these 33 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `v_cpr`.

**Joins to other registers:**

- `v_cpr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>atc</code> ATC (Anatomical Therapeutic Chemical), not listed</summary>

Not listed here - see [DST's classification](https://atcddd.fhi.no/atc/structure_and_principles/)

</details>

- **`atc`:** As a rule, filter on the full 7-character code rather than on the level columns: `atc2` holds three characters, so a longer pattern matched against it can never match, and it returns nothing at all with no error. The level columns are well suited to grouping, and to filtering when every code you want is the same length as the column.

Where these values come from:

- **`atc`:** [WHO ATC/DDD Index](https://atcddd.fhi.no/atc/structure_and_principles/).

</details>

**Worth knowing:**

- **`k_adm_id`:** Unique only together with `k_region_id`. Under reporting guide 2.0 it is a new synthetic key that "Er ikke kompatibel, med nøglen i version 1.x", so it cannot link rows from before and after a region's move to 2.0.
- **`k_region_id`:** The region that gave or dispensed the medicine, not the patient's home region. The declaration says it holds the "regionsnummer" but publishes no code list, so check the values in your delivery before labelling them.
- **`d_adm`:** A datetime, not a date. For a continuous infusion some regions report the start and some the take-down time, and this changed over time; see the region tables in section 4.1.11.
- **`v_cpr`:** The patient's CPR number or a replacement CPR number. Replacement numbers are not unique across regions, so SDS says to read this column together with `k_region_id`. Check the name in your delivery with `colnames()` before joining to `bef`.
- **`v_adm_dosis`:** The dose given, or the total amount dispensed. Before reporting guide 2.0 several regions also reported dose 0 for administrations that were planned but not given, and the components of a mixture may carry no dose. Read it with `v_adm_dosis_enhed`.
- **`c_atc`:** The ATC code valid at the time of administration, at level 5 where possible. WHO revises ATC every year, so a drug can change code during your study period: filter on the old and the new code. Some rows from Midtjylland and Syddanmark have "ÅÅ" instead of an ATC code.
- **`c_slettet`:** 1 for a row that was reported and later deleted in the hospital system. Deleted rows stay in the register, so drop them before counting.
