<!-- Generated from schema/registers/vnds.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of VNDS on one page](registers/vnds.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`pnr`** | Personal identifier | character | join key |
| `indud_kode` | Immigration or emigration | character | code |
| `haend_dato` | Date of the migration event | date | date |
| `indud_land` | Country migrated from or to | character | code |

<details>
<summary>All other columns (2)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `cprtjek` | CPR check | character | value |
| `cprtype` | CPR type | character | value |

</details>

*No published source gives a data type for 6 of these 6 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>indud_kode</code> Indud_kode (migration direction), 2 codes</summary>

::: {.rg-values}

`I`
:   Indvandring

`U`
:   Udvandring

:::

</details>

- **`indud_kode`:** Use `U` for censoring at emigration. People who never emigrated have no `U` event at all, so they are simply absent rather than carrying a missing date. Two caveats from the guide: CPR only has complete immigration and emigration data from 1971, so someone who immigrated before that has no event and looks resident since birth; and a move to Greenland is a status of its own in CPR rather than an emigration. Confirm the values on your own delivery.

Where these values come from:

- **`indud_kode`:** [DST's variable list for VNDS](https://www.dst.dk/extranet/ForskningVariabellister/VNDS%20-%20Historiske%20vandringer.html).

</details>

**Worth knowing:**

- **`indud_land`:** Not listed in the guide's own table. The country code set has not been sourced.
