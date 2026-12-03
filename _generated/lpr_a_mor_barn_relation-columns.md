<!-- Generated from schema/registers/lpr_a_mor_barn_relation.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_MOR_BARN_RELATION on one page](registers/lpr_a_mor_barn_relation.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_MOR_BARN_RELATION`** | Mother-child relation identifier | character | join key |
| **`PNR_BARN`** | Child's personal identification number | character | join key |
| **`PNR_MOR`** | Mother's personal identification number | character | join key |

<details>
<summary>All other columns (13)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `DW_EK_BORGER_BARN` | Child's citizen identifier | character | code |
| `DW_EK_BORGER_MOR` | Mother's citizen identifier | character | code |
| `BORGER_KOEN_BARN` | Child's sex code | character | code |
| **`DW_EK_FORLOEB_BARN`** | Child's course identifier | character | join key |
| **`DW_EK_FORLOEB_MOR`** | Mother's course identifier | character | join key |
| `FORL_LABEL_BARN` | Child's course label code | character | code |
| `FORL_LABEL_BARN_TEKST` | Child's course label, text | character | derived |
| `FORL_LABEL_MOR` | Mother's course label code | character | code |
| `FORL_LABEL_MOR_TEKST` | Mother's course label, text | character | derived |
| `FORL_REF_TYPE_BARN` | Child's course reference type code | character | code |
| `FORL_REF_TYPE_BARN_TEKST` | Child's course reference type, text | character | derived |
| `CPRTJEK` | CPR check code | character | code |
| `CPRTYPE` | CPR type code | character | code |

- **`DW_EK_BORGER_BARN`:** A citizen data-warehouse key for the child, alongside the plain PNR_BARN - LPR3's own internal identifier, not something to join other registers on directly.
- **`BORGER_KOEN_BARN`:** The child's sex. Not confirmed to share `koen`'s numeric or `mfr_koen`'s letter encoding - DST gives no value definition here.
- **`DW_EK_FORLOEB_BARN`:** The child's LPR3 course-element key - joins to lpr_a_kontakt's own course-element references.
- **`DW_EK_FORLOEB_MOR`:** The mother's LPR3 course-element key.
- **`FORL_LABEL_BARN`:** An SKS course-label code for the child's course element, the same concept as mfr_barn_forloeb.yaml's own ForloebLabel.
- **`FORL_LABEL_BARN_TEKST`:** The text label for FORL_LABEL_BARN - this _TEKST-suffix pattern (a code column plus its own derived-text sibling) recurs across most other columns in this register and the rest of the LPR_A_* family newly found in this same pass.
- **`FORL_REF_TYPE_BARN`:** How the child's course element is referenced, the same concept as mfr_barn_forloeb.yaml's own ForloebReferenceMaade.
- **`CPRTJEK`:** Same name as ftbarn.yaml's own CPRTJEK - not confirmed to share its meaning or values, DST documents neither.

</details>

*No published source gives a data type for 16 of these 16 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR_BARN`, `PNR_MOR`.

**Joins to other registers:**

- `PNR_BARN` joins to **BEF** (many-to-one).
- `PNR_MOR` joins to **BEF** (many-to-one).
- `PNR_BARN` joins to **MFR_NYFOEDTE** (one-to-one).
