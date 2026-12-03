<!-- Generated from schema/registers/lpr_foedsler.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_FOEDSLER on one page](registers/lpr_foedsler.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |

<details>
<summary>All other columns (8)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `d_smendto` | Last menstruation date | date | date |
| `v_flernr` | Child number in a multiple birth (a-f) | character | value |
| `v_jmbes` | Number of midwife visits | numeric | value |
| `v_langde` | Newborn length, cm | numeric | value |
| `v_lbes` | Number of doctor visits | numeric | value |
| `v_paritet` | Parity (completed pregnancies, including stillbirths and this birth) | numeric | value |
| `v_spbes` | Number of specialist doctor visits | numeric | value |
| `v_vagt` | Newborn weight, grams | numeric | value |

- **`d_smendto`:** Used to estimate gestational age - a self-reported/clinically-estimated date, not confirmed against any independent source in this schema.
- **`v_flernr`:** Letter-coded (a-f), not numeric - the same multiple-birth concept as mfrhjmfo.yaml/mfrdfoed.yaml's own BARNSNUMMER_FLERFOLDSFOEDSEL, but with a different value encoding.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).

**Worth knowing:**

- **`recnum`:** Joins to the MOTHER's contact in lpr_adm - the newborn is not assumed to have its own recnum here.
