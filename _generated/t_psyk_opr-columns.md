<!-- Generated from schema/registers/t_psyk_opr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of T_PSYK_OPR on one page](registers/t_psyk_opr.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `c_opr` | Operation code | character | code |

<details>
<summary>All other columns (3)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_komb` | Combination code | character | code |
| `c_oafd` | Operating department | character | code |
| `c_osgh` | Operating hospital | character | code |

- **`c_komb`:** Same bare label as lpr_opr.yaml's own c_komb - DST does not define what is being combined.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

**Worth knowing:**

- **`c_opr`:** ICD8-era operation code, not comparable to t_psyk_sksopr.yaml's SKS codes without a crosswalk.
