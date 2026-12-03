<!-- Generated from schema/registers/t_psyk_afl.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of T_PSYK_AFL on one page](registers/t_psyk_afl.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |

<details>
<summary>All other columns (8)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_oafd` | Operating department | character | code |
| `c_opr` | Planned operation code | character | code |
| `c_oprart` | Operation code type | character | code |
| `c_osgh` | Operating hospital | character | code |
| `c_tilopr` | Supplementary operation code | character | code |
| `d_odto` | Planned operation date | date | date |
| `v_ominut` | Planned operation time, minutes | numeric | value |
| `v_otime` | Planned operation time, hour | numeric | value |

- **`c_opr`:** The operation that was cancelled - not a completed one, so these rows should not be added to psychiatric operations counts elsewhere.

</details>

*No published source gives a data type for 9 of these 9 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).
