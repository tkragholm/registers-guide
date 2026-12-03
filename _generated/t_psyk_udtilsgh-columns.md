<!-- Generated from schema/registers/t_psyk_udtilsgh.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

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

*No published source gives a data type for 3 of these 3 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).
