<!-- Generated from schema/registers/lpr_a_procregistrering.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_PROCREGISTRERING on one page](registers/lpr_a_procregistrering.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`dw_ek_kontakt`** | Contact identifier | character | join key |
| `proc_kode` | Procedure code | character | code |
| `proc_starttidspunkt` | Procedure start | datetime | date |
| `proc_kode_type` | Procedure code type | character | code |
| `proc_sluttidspunkt` | Procedure end | datetime | date |
| `proc_parent_kode` | Parent procedure code | character | code |
| `dw_ek_forloeb` | Course identifier | character | code |
| `flag_proc_uden_kont` | Procedure without a contact | character | code |
| `lprindberetningssystem` | Reporting system | character | code |

<details>
<summary>All other columns (11)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `dw_ek_procedureregistrering` | Procedure registration identifier | character | identifier |
| `dw_sk_sygehusophold` | Hospital stay identifier | character | code |
| `proc_indb_tidspunkt` | Reporting time | datetime | date |
| `proc_kode_tekst` | Procedure code, text | character | value |
| `proc_kode_type_tekst` | Procedure code type, text | character | value |
| `proc_parent_kode_tekst` | Parent procedure code, text | character | value |
| `proc_parent_kode_type` | Parent procedure code type | character | code |
| `proc_parent_kode_type_tekst` | Parent procedure code type, text | character | value |
| `proc_lpr_entity_id` | LPR entity identifier | character | code |
| `prod_enh` | Performing unit | character | code |
| `prod_inst` | Performing institution | character | code |

- **`dw_ek_procedureregistrering`:** Only filled for course procedures and for contact procedures with their own payer (different from the contact's payer). It is the key to the payment table (lpr_a_betalingsoplysninger), not a general procedure id (Vejledning til LPR3_F, sections 3.4-3.6).
- **`proc_indb_tidspunkt`:** When the procedure was reported, not when it happened. Recent months look incomplete because reporting lags.

</details>

*DST publishes no labels for 20 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 20 of these 20 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

<details class="rg-sys">
<summary><code>sks</code> SKS procedure codes, not listed</summary>

Not listed here - see [DST's classification](https://medinfo.dk/sks/brows.php)

</details>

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

- **`sks`:** The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().
- **`lprindberetningssystem`:** Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>

**Worth knowing:**

- **`dw_ek_kontakt`:** The key to lpr_a_kontakt, which is where pnr lives. This table carries no person identifier of its own. Empty by design for course procedures, which are done without the patient present (conferences, statements, analyses, assessments). Those carry dw_ek_forloeb instead. Sundhedsdatastyrelsen expects relatively few of them among the surgical procedures (Vejledning til LPR3_F, section 3.4).
- **`proc_starttidspunkt`:** A datetime, not a date. as.Date() it before comparing with an index date.
- **`proc_kode_type`:** "P" marks a procedure, "+" an add-on code. An add-on code modifies the procedure above it and is not a procedure in its own right, so counting all rows overcounts. LPR3 also has a third type, "I" for indication: the overall aim of the treatment or the specific indication for a procedure. Reporting it is voluntary, it is not a procedure, and the data do not say which of the other procedures on the contact or course it refers to. In Sundhedsdatastyrelsen's LPR3_F model the "I" rows sit only with the non-surgical procedures. Check whether your LPR_A table has them before counting (Vejledning til LPR3_F, sections 3.4-3.5).
- **`proc_parent_kode`:** LPR3 nests procedures the same way it nests diagnoses: an add-on code points at the procedure it belongs to.
- **`dw_ek_forloeb`:** One level above the contact. Where dw_ek_kontakt is empty, this is the only route back to a person, and it reaches a whole course of treatment rather than a single contact.
- **`flag_proc_uden_kont`:** Flags a procedure with no contact attached. Those rows cannot be joined to lpr_a_kontakt at all, so a plain inner join drops them silently.
- **`lprindberetningssystem`:** Filter to "LPR3" when combining with LPR2, or contacts reported under both systems are counted twice.
