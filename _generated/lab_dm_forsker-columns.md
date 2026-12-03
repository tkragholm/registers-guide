<!-- Generated from schema/registers/lab_dm_forsker.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LAB_DM_FORSKER on one page](registers/lab_dm_forsker.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`patient_cpr`** | Personal identifier | character | join key |
| `samplingdate` | Sampling date | date | date |
| `analysiscode` | Analyte code | character | code |
| `value` | Result | character | value |
| `unit` | Unit | character | code |

<details>
<summary>All other columns (9)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `samplingtime` | Sampling time | character | value |
| `resulttype` | Result type | character | code |
| `laboratorium_idcode` | Laboratory identifier | character | code |
| `referenceinterval_lowerlimit` | Reference interval, lower limit | character | value |
| `referenceinterval_upperlimit` | Reference interval, upper limit | character | value |
| `resultvalidation` | Result validation | character | code |
| `rekvirent_id` | Requester identifier | character | code |
| `rekvirent_idtype` | Requester identifier type | character | code |
| `operator` | Operator | character | code |

- **`samplingtime`:** Not in the narrower `lab_forsker` table.
- **`resulttype`:** Whether the result is numeric or alphanumeric. Use it to split the two before converting anything.
- **`laboratorium_idcode`:** A MedCom laboratory code. Coverage starts at different dates per laboratory, so this column is what tells you whether a gap in a series is clinical or administrative.
- **`resultvalidation`:** Not in the narrower `lab_forsker` table.
- **`operator`:** Carries the "less than" or "greater than" sign when a result is reported as below or above a detection limit. Ignoring it turns a censored value into an exact one.

</details>

*No published source gives a data type for 13 of these 14 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `patient_cpr`.

**Joins to other registers:**

- `patient_cpr` joins to **BEF** (many-to-one).

**Worth knowing:**

- **`patient_cpr`:** Results carrying only a replacement CPR number are filtered out before the research table is built, so every row here has a real personal identifier. The narrower `laboratorieproevesvar` table calls this column `cprnummer`.
- **`samplingdate`:** When the sample was taken, not when the result was reported. This guide previously called the column `samplingdato`, which does not exist.
- **`analysiscode`:** Which analysis was done, coded in NPU or the Danish DNK terminology. This is the column the guide used to call `npu`, which does not exist. Only NPU- and DNK-coded results reach the research table, about 95 per cent of all results: anything coded with a laboratory's own local code is absent.
- **`value`:** Text, not a number. Alongside numeric results the table holds a fixed set of words: POSITIV, NEGATIV, NORMAL, IKKE PAAVIST, PAAVIST, INGEN VAEKST, FORHOEJET and the blood-type codes. as.numeric() turns every one of those into NA without warning, which drops exactly the samples where something was found. The narrower `laboratorieproevesvar` table calls this column `samplevalue`.
- **`unit`:** Never compare values across laboratories without checking this. Different equipment and sample material mean the same analyte code can need different interpretation, within one laboratory over time as well.
