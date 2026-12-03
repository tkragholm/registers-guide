<!-- Generated from schema/registers/lpr_a_sghophold.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of LPR_A_SGHOPHOLD on one page](registers/lpr_a_sghophold.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`DW_EK_SYGEHUSOPHOLD`** | Hospital stay identifier | character | join key |
| **`PNR`** | Personal identification number | character | join key |

<details>
<summary>All other columns (23)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `DW_SK_SYGEHUSOPHOLD` | Hospital stay surrogate key | character | code |
| `DW_EK_BORGER` | Citizen identifier | character | code |
| `CPRTJEK` | CPR check code | character | code |
| `CPRTYPE` | CPR type code | character | code |
| `BORGER_KOEN` | Citizen sex code | character | code |
| `BORGER_ALDER_AAR_IND` | Age in years at admission | numeric | value |
| `BORGER_BO_REG_UD` | Region of residence at discharge | character | code |
| `SGH_OPH_ORG_REG_UD` | Organisational region at discharge | character | code |
| `SGH_OPH_STARTTIDSPUNKT` | Hospital stay start | date | date |
| `SGH_OPH_SLUTTIDSPUNKT` | Hospital stay end | date | date |
| `SGH_OPH_TYPE` | Hospital stay type code | character | code |
| `SGH_OPH_PRIORITET` | Hospital stay priority code | character | code |
| `BEH_TYPE_SGH_OPH` | Treatment type code | character | code |
| `FLAG_BEH_TYPE_PSYKIATRI` | Psychiatric treatment flag | character | code |
| `FLAG_BEH_TYPE_SOMATIK` | Somatic treatment flag | character | code |
| `FLAG_SGH_TYPE_HOSP` | Hospital facility flag | character | code |
| `FLAG_SGH_TYPE_OFF` | Public facility flag | character | code |
| `FLAG_SGH_TYPE_PRV` | Private facility flag | character | code |
| `FLAG_SGH_OPH_FINANSIERING_OFF` | Public financing flag | character | code |
| `FLAG_SGH_OPH_FINANSIERING_PRV` | Private financing flag | character | code |
| `ANTAL_KONT_SGH_OPH` | Number of contacts in the stay | numeric | value |
| **`DW_EK_KONTAKT_FOERSTE`** | First contact identifier | character | join key |
| **`DW_EK_KONTAKT_SIDSTE`** | Last contact identifier | character | join key |

- **`DW_SK_SYGEHUSOPHOLD`:** A surrogate key distinct from DW_EK_SYGEHUSOPHOLD - the SK/EK distinction is not documented, matching mfr_nyfoedte.yaml's own dw_sk_sygehusophold column on lpr_a_kontakt.
- **`BORGER_KOEN`:** Not confirmed to share `koen`'s numeric or `mfr_koen`'s letter encoding.
- **`BORGER_ALDER_AAR_IND`:** Age in years at admission (ind = indlaeggelse), by the variable name.
- **`BORGER_BO_REG_UD`:** Region of residence at discharge (ud = udskrivelse), by the variable name. Not confirmed to share `reg`'s numbering.
- **`SGH_OPH_PRIORITET`:** Priority (acute/planned), the same concept as lpr_a_kontakt's own Prioritet column.
- **`BEH_TYPE_SGH_OPH`:** Treatment type (behandling) for the stay - see the two FLAG_BEH_TYPE_* columns below for the psychiatric/somatic split of the same concept.
- **`FLAG_BEH_TYPE_PSYKIATRI`:** Whether this stay was psychiatric treatment, by the variable name.
- **`FLAG_BEH_TYPE_SOMATIK`:** Whether this stay was somatic treatment, by the variable name.
- **`FLAG_SGH_TYPE_HOSP`:** Whether the responsible facility was a hospital, by the variable name - see FLAG_SGH_TYPE_OFF/_PRV for the public/private split.
- **`FLAG_SGH_TYPE_OFF`:** Public (offentlig) facility indicator.
- **`FLAG_SGH_TYPE_PRV`:** Private facility indicator - together with the two columns above this distinguishes public/private hospital/non-hospital care in one stay, the same distinction the newly found PRIV_* register family (not in this schema) covers in full for private hospitals specifically.
- **`FLAG_SGH_OPH_FINANSIERING_OFF`:** Public financing (finansiering) of the stay, distinct from who ran the facility (FLAG_SGH_TYPE_*).
- **`FLAG_SGH_OPH_FINANSIERING_PRV`:** Private financing of the stay.
- **`ANTAL_KONT_SGH_OPH`:** Number of lpr_a_kontakt rows grouped into this one stay - the count that makes this table more than a simple first/last-contact wrapper.
- **`DW_EK_KONTAKT_FOERSTE`:** The first (foerste) contact in the stay - joins to lpr_a_kontakt.
- **`DW_EK_KONTAKT_SIDSTE`:** The last (sidste) contact in the stay.

</details>

*No published source gives a data type for 25 of these 25 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR`.

**Joins to other registers:**

- `PNR` joins to **BEF** (many-to-one).
- `DW_EK_KONTAKT_FOERSTE` joins to **LPR_A_KONTAKT** (one-to-one).
