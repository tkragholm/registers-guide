<!-- Generated from schema/registers/ftforael.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of FTFORAEL on one page](registers/ftforael.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`PNR`** | Personal identifier | character | join key |
| **`FORAELDER_PNR`** | Parent's personal identifier | character | join key |
| `MOR_FAR` | Whether the parent is the mother or the father | character | code |

<details>
<summary>All other columns (17)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `FOED_DAG` | Date of birth | date | date |
| `DOED_DATO` | Child's date of death | date | date |
| `MDOED` | Death marker (stillborn, died in first year, survived first year, died later) | character | code |
| `FLERFOLD` | Multiple birth (single, twin, triplet, quadruplet) | character | code |
| `ADOP` | Adoptive or other non-biological relation to the child | character | code |
| `PARITET` | Mother's delivery number as recorded in MFR | numeric | value |
| `DEMOGRAFISK_PARITET` | Child's birth order among live-born siblings | numeric | value |
| `ENKELT_PARITET` | Child's order among singleton-born siblings | numeric | value |
| `FAMILIE_PARITET` | Child's order among siblings who survived their first year | numeric | value |
| `MEDICINSK_PARITET` | Mother's delivery number (stillbirths count, a multiple birth counts once) | numeric | value |
| `DEMOGRAFISK_SPACING` | Days to the next live-born sibling | numeric | value |
| `ENKELT_SPACING` | Days to the next singleton-born sibling | numeric | value |
| `FAMILIE_SPACING` | Days to the next sibling, both surviving their first year | numeric | value |
| `MEDICINSK_SPACING` | Days to the mother's next delivery | numeric | value |
| `CPRTJEK` | CPR check | character | code |
| `CPRTYPE` | CPR type | character | code |
| `VERSION` | Module data version | character | value |

- **`FOED_DAG`:** The child's birth date, not the parent's.
- **`ADOP`:** Adoption indicator, by the variable name - not confirmed by any DST description text, and no code values given.
- **`PARITET`:** A simple sequential birth number for the mother (labelled specifically as "moderens fødsel nummer"), distinct from the four PARITET/SPACING variant columns below, which DST does not further define relative to this one or to each other.

</details>

*No published source gives a data type for 20 of these 20 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR`.

**Joins to other registers:**

- `PNR` joins to **FTBARN** (many-to-one).
- `FORAELDER_PNR` joins to **BEF** (many-to-one).

**Worth knowing:**

- **`PNR`:** The child's own personnummer, joining back to ftbarn.PNR - not the parent's.
- **`FORAELDER_PNR`:** The parent's personnummer, joining to bef.pnr. Which parent (mother or father) is given by MOR_FAR.
- **`MOR_FAR`:** Value codes not given by DST's page (likely something like Mor/Far, not confirmed). Group by PNR and count rows before assuming every child has exactly two: a child with an unknown or unregistered parent has only one row here, for the parent that is known.
