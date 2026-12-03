<!-- Generated from schema/registers/lpr_pas.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_PAS on one page](registers/lpr_pas.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |

<details>
<summary>All other columns (6)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_passarsag` | Passive waiting time reason code | character | code |
| `d_passldto` | Passive waiting time end date | date | date |
| `d_passtdto` | Passive waiting time start date | date | date |
| `c_tilbafd` | Return department code | character | code |
| `c_tilbsgh` | Return hospital code | character | code |
| `d_tilbdto` | Return date | date | date |

- **`d_passldto`:** Read as the END date: this schema follows LPR2's own SLDTO=slut(end) / STDTO=start naming convention, confirmed on lpr_vente.yaml's matching d_vsldto/d_vstdto pair - not independently labelled by DST for this specific column.
- **`d_passtdto`:** Read as the START date under the same SLDTO/STDTO convention as d_passldto above.
- **`c_tilbafd`:** tilbage = back/return: the department the patient returned to once active treatment resumed, by the variable name.

</details>

*No published source gives a data type for 7 of these 7 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
