<!-- Generated from schema/registers/lpr_udtilsgh.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `c_udtilsgh` | Discharged to hospital code | character | code |

<details>
<summary>All other columns (1)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_udtilafd` | Discharged to department code | character | code |

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
