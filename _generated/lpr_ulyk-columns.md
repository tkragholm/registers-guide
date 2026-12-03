<!-- Generated from schema/registers/lpr_ulyk.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `c_ulyk` | Accident/injury code | character | code |

<details>
<summary>All other columns (2)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_art` | Supplementary code indicator | character | code |
| `c_tilulyk` | Supplementary accident code | character | code |

- **`c_art`:** Same add-on mechanism as lpr_diag.yaml's diagnosis add-on codes and lpr_afl.yaml's c_oprart: flags that c_tilulyk holds a supplementary code rather than c_ulyk being a standalone accident code.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
