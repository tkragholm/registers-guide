<!-- Generated from schema/registers/lpr_bes.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `d_ambdto` | Date of outpatient visit | date | date |

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
