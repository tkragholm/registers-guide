<!-- Generated from schema/registers/lpr_a_forloebsmarkoer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_FORLOEBSMARKOER on one page](registers/lpr_a_forloebsmarkoer.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | Course identifier | character | join key |
| `MARKOER` | Marker code | character | code |

<details>
<summary>All other columns (7)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `DW_EK_HELBREDSFORLOEB` | Health course identifier | character | code |
| `DW_EK_MARKOERREGISTRERING` | Marker registration identifier | character | identifier |
| `LPRINDBERETNINGSSYSTEM` | Reporting system | character | code |
| `MARKOER_INDB_TIDSPUNKT` | Marker reporting time | datetime | date |
| `MARKOER_SKS_TYPE` | Marker SKS code type | character | code |
| `MARKOER_TEKST` | Marker, text | character | derived |
| `MARKOER_TIDSPUNKT` | Marker event time | datetime | date |

- **`DW_EK_HELBREDSFORLOEB`:** A level above dw_ek_forloeb, not documented anywhere else in this schema - a helbredsforloeb can group several forloeb rows. Not confirmed to match any single row in lpr_a_forloeb.yaml one-to-one.
- **`LPRINDBERETNINGSSYSTEM`:** Filter to 'LPR3' when combining with LPR2, or the same marker risks being counted under both systems.
- **`MARKOER_INDB_TIDSPUNKT`:** When the marker was reported to LPR3, not necessarily when the event happened - see markoer_tidspunkt for that.
- **`MARKOER_TEKST`:** The text label for markoer - the practical way to read this column without a SKS browser lookup.
- **`MARKOER_TIDSPUNKT`:** By LPR3_F's own definition (section 3.9) a marker IS its timestamp - this is the actual event time, distinct from markoer_indb_tidspunkt (when it was reported).

</details>

*No published source gives a data type for 7 of these 9 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).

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

**Worth knowing:**

- **`DW_EK_FORLOEB`:** No unique key exists for this table (Sundhedsdatastyrelsen's LPR3_F guidance, section 3.9): every row hangs off the course it was registered on.
- **`MARKOER`:** Three logical kinds share this one column, distinguished only by which code fires: a single-event marker (e.g. informed consent given), a period-start marker (e.g. referred for workup), or a period-end marker (e.g. cancer pathway ended). Not every period has both a start and an end marker: some periods hand off to the next with only a start.
