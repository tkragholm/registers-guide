<!-- Generated from schema/registers/lpr_a_kontaktlokation.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_KONTAKTLOKATION on one page](registers/lpr_a_kontaktlokation.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `KONT_LOK_ENH` | Location SOR unit code | character | code |

<details>
<summary>All other columns (10)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_KONTAKT`** | Contact identifier | character | join key |
| `DW_EK_KONTAKTLOKATION` | Contact location identifier | character | identifier |
| `FLAG_FRAVAER` | Absence flag | character | code |
| `KONT_LOK_ENH_HOVEDSPEC` | Location unit main specialty code | character | code |
| `KONT_LOK_FRAVAER` | Location absence/leave code | character | code |
| `KONT_LOK_FRAVAER_TEKST` | Location absence/leave, text | character | derived |
| `KONT_LOK_INDB_TIDSPUNKT` | Location reporting time | datetime | date |
| `KONT_LOK_INST` | Location institution code | character | code |
| `KONT_LOK_SLUTTIDSPUNKT` | Location end | datetime | date |
| `KONT_LOK_STARTTIDSPUNKT` | Location start | datetime | date |

- **`FLAG_FRAVAER`:** Whether this location row represents an absence/leave rather than a physical stay - see kont_lok_fravaer for the specific absence code.

</details>

*No published source gives a data type for 10 of these 11 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).

**Worth knowing:**

- **`KONT_LOK_ENH`:** The specific SOR (Sundhedsvaesenets Organisationsregister) unit the citizen physically stayed at. If only the RESPONSIBLE unit for the whole contact is needed rather than the physical location, use sorenhed_ans on lpr_a_kontakt/lpr_a_forloeb instead (LPR3_F guidance, section 3.2) - this table is not needed for that simpler question.
