<!-- Generated from schema/registers/t_psyk_sksopr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of T_PSYK_SKSOPR on one page](registers/t_psyk_sksopr.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `c_opr` | Procedure code | character | code |

<details>
<summary>All other columns (7)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_oafd` | Performing department | character | code |
| `c_oprart` | Procedure code type | character | code |
| `c_osgh` | Performing hospital | character | code |
| `c_tilopr` | Supplementary procedure code | character | code |
| `d_odto` | Procedure date | date | date |
| `v_ominut` | Procedure time, minutes | numeric | value |
| `v_otime` | Procedure time, hour | numeric | value |

- **`c_oprart`:** '+' marks a supplementary code held in c_tilopr, the same add-on mechanism as lpr_diag.yaml's diagnosis add-on codes.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>sks</code> SKS procedure codes, not listed</summary>

Not listed here - see [DST's classification](https://medinfo.dk/sks/brows.php)

</details>

- **`sks`:** The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().

Where these values come from:

- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).

</details>
