<!-- Generated from schema/registers/lpr_a_procregistrering_aflys.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_PROCREGISTRERING_AFLYS on one page](registers/lpr_a_procregistrering_aflys.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `PROC_KODE` | Procedure code | character | code |

<details>
<summary>All other columns (18)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | Course identifier | character | join key |
| **`DW_EK_KONTAKT`** | Contact identifier | character | join key |
| `DW_EK_PROCEDUREREGISTRERING` | Procedure registration identifier | character | identifier |
| **`DW_SK_SYGEHUSOPHOLD`** | Hospital stay identifier | character | join key |
| `FLAG_PROC_UDEN_KONT` | Procedure without a contact | character | code |
| `LPRINDBERETNINGSSYSTEM` | Reporting system | character | code |
| `PROC_INDB_TIDSPUNKT` | Procedure reporting time | datetime | date |
| `PROC_KODE_TEKST` | Procedure code, text | character | derived |
| `PROC_KODE_TYPE` | Procedure code type | character | code |
| `PROC_KODE_TYPE_TEKST` | Procedure code type, text | character | derived |
| `PROC_PARENT_KODE` | Parent procedure code | character | code |
| `PROC_PARENT_KODE_TEKST` | Parent procedure code, text | character | derived |
| `PROC_PARENT_KODE_TYPE` | Parent procedure code type | character | code |
| `PROC_PARENT_KODE_TYPE_TEKST` | Parent procedure code type, text | character | derived |
| `PROC_SLUTTIDSPUNKT` | Procedure end | datetime | date |
| `PROC_STARTTIDSPUNKT` | Procedure start | datetime | date |
| `PROD_ENH` | Producing unit code | character | code |
| `PROD_INST` | Producing institution code | character | code |

- **`DW_EK_PROCEDUREREGISTRERING`:** Not confirmed to share lpr_a_procregistrering's own key space, even though the column is named identically.
- **`DW_SK_SYGEHUSOPHOLD`:** Same surrogate-key pattern as lpr_a_procregistrering.yaml's own dw_sk_sygehusophold and lpr_a_sghophold.yaml's own key pair.
- **`FLAG_PROC_UDEN_KONT`:** Same concept as lpr_a_procregistrering.yaml's own flag_proc_uden_kont: flags a row with no contact attached, so a plain inner join to lpr_a_kontakt drops it silently.
- **`PROC_KODE_TYPE`:** Same 'P' (procedure) vs '+' (add-on code) distinction documented on lpr_a_procregistrering.yaml's own proc_kode_type - not independently confirmed here since DST gives no label.
- **`PROC_PARENT_KODE`:** An add-on code points at the procedure it belongs to, same nesting pattern as lpr_a_procregistrering.yaml.
- **`PROC_SLUTTIDSPUNKT`:** For a cancelled registration, likely the planned rather than actual end - not confirmed by any documentation found.
- **`PROC_STARTTIDSPUNKT`:** Likely the planned rather than actual start, for the same reason as proc_sluttidspunkt - not confirmed.

</details>

*No published source gives a data type for 19 of these 19 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`, `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).
- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).
- `DW_SK_SYGEHUSOPHOLD` joins to **LPR_A_SGHOPHOLD** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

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

<details class="rg-sys">
<summary><code>sks</code> SKS procedure codes, not listed</summary>

Not listed here - see [DST's classification](https://medinfo.dk/sks/brows.php)

</details>

- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.
- **`sks`:** The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).
- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).

</details>
