<!-- Generated from schema/registers/lpr_vente.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |

<details>
<summary>All other columns (3)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_vstatus` | Waiting period status code | character | code |
| `d_vsldto` | Waiting period end date | date | date |
| `d_vstdto` | Waiting period start date | date | date |

- **`d_vsldto`:** Read as the END date, following LPR2's own SLDTO=slut(end) naming convention - not independently labelled by DST for this column.
- **`d_vstdto`:** Read as the START date under the same SLDTO/STDTO convention as d_vsldto above.

</details>

*No published source gives a data type for 4 of these 4 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
