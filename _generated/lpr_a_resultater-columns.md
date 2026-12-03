<!-- Generated from schema/registers/lpr_a_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_RESULTATER on one page](registers/lpr_a_resultater.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `RES_INDB` | Result report type code | character | code |

<details>
<summary>All other columns (22)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | Course identifier | character | join key |
| **`DW_EK_KONTAKT`** | Contact identifier | character | join key |
| **`DW_EK_PROCEDUREREGISTRERING`** | Procedure registration identifier | character | join key |
| `DW_EK_RESULTATINDBERETNING` | Result report identifier | character | identifier |
| `LPRINDBERETNINGSSYSTEM` | Reporting system | character | code |
| `RES_INDB_ANS` | Result reported by code | character | code |
| `RES_INDB_ANS_INST` | Responsible institution code | character | code |
| `RES_INDB_LPR_ENTITY_ID` | Result report LPR entity ID | character | code |
| `RES_INDB_STATUS` | Result report status code | character | code |
| `RES_INDB_STATUS_TEKST` | Result report status, text | character | derived |
| `RES_INDB_TEKST` | Result report type, text | character | derived |
| `RES_INDB_TIDSPUNKT` | Result report time | datetime | date |
| `RES_TYPE` | Result value type code | character | code |
| `RES_TYPE_TEKST` | Result value type, text | character | derived |
| `RES_UDFOERT_TIDSPUNKT` | Result performed time | datetime | date |
| `RES_VAERDI_PNR` | Result value, personal-number type | character | value |
| `RES_VAERDI_TAL` | Result value, numeric type | numeric | value |
| `RES_VAERDI_TEKST` | Result value, text type | character | value |
| `RES_VAERDI_TIDSPUNKT` | Result value, datetime type | datetime | value |
| `TRIGGERKODE` | Trigger code | character | code |
| `TRIGGERKODE_TEKST` | Trigger, text | character | derived |
| `TRIGGERTYPE` | Trigger type code | character | code |

- **`DW_EK_FORLOEB`:** A result report is always tied to at least a course, per LPR3_F's guidance (section 3.7) - dw_ek_forloeb should be the most reliably populated of the three join keys here.
- **`RES_INDB_ANS`:** Reads as the responsible (ansvarlig) reporter of the result - not confirmed by DST documentation beyond the column name.
- **`RES_TYPE`:** Marks which of the four RES_VAERDI_* typed columns is actually populated for this row - not confirmed by DST documentation, inferred from the four parallel typed value columns below.
- **`RES_UDFOERT_TIDSPUNKT`:** When the underlying clinical event happened, distinct from res_indb_tidspunkt (when the report was submitted).
- **`RES_VAERDI_PNR`:** One of four typed value columns (PNR/TAL/TEKST/TIDSPUNKT) for the same underlying result - only one should be populated per row, per res_type. Not confirmed by DST documentation.

</details>

*No published source gives a data type for 20 of these 23 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`, `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).
- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).
- `DW_EK_PROCEDUREREGISTRERING` joins to **LPR_A_PROCREGISTRERING** (many-to-one).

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
