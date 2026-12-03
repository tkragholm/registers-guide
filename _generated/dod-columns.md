<!-- Generated from schema/registers/dod.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of DOD on one page](registers/dod.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`pnr`** | Personal identifier | character | join key |
| `doddato` | Date of death | date | date |

<details>
<summary>All other columns (3)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `alder_haend` | Age at the time of death | integer | value |
| `cprtjek` | CPR check | character | value |
| `cprtype` | CPR type | character | value |

</details>

*No published source gives a data type for 5 of these 5 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

**Worth knowing:**

- **`doddato`:** This is the column to censor on. Not `d_dodsdto`, which belongs to DODSAARS and stops in 2001.
