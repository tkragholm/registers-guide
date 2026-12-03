<!-- Generated from schema/registers/lpr_a_henvisning_tillaeg.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_HENVISNING_TILLAEG on one page](registers/lpr_a_henvisning_tillaeg.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `HENV_AARSAG_TILL` | Referral reason addendum code | character | code |

<details>
<summary>All other columns (4)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | Course identifier | character | join key |
| **`DW_EK_KONTAKT`** | Contact identifier | character | join key |
| `HENV_AARSAG_TILL_TEKST` | Referral reason addendum, text | character | derived |
| `LPRINDBERETNINGSSYSTEM` | Reporting system | character | code |

- **`DW_EK_KONTAKT`:** A referral reason can be registered on a course OR a contact (Sundhedsdatastyrelsen's LPR3_F guidance, section 3.10): a row here may have one of dw_ek_forloeb/dw_ek_kontakt populated and the other empty, not necessarily both.

</details>

*No published source gives a data type for 5 of these 5 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`, `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).
- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

<details class="rg-sys">
<summary><code>lprindberetningssystem</code> Reporting system (LPR_A lprindberetningssystem), 4 codes</summary>

::: {.rg-values}

`LPR3`
:   \ 

`MiniPAS`
:   \ 

`LPR2`
:   \ 

`LPR1`
:   \ 

:::

</details>

- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
