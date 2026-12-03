<!-- Generated from schema/registers/lpr_opr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_OPR on one page](registers/lpr_opr.qmd): joins with the years both registers cover, sources, and where the guide uses it.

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

- **`c_komb`:** DST's own label is bare ('Kombination') with no further definition of what is being combined - not confirmed beyond the label itself.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).

**Worth knowing:**

- **`c_opr`:** ICD8-era operation code, not comparable to lpr_sksopr.yaml's SKS codes without a crosswalk - the two schemes are not simply renamed versions of each other.
