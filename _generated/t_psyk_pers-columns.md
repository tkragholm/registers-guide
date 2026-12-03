<!-- Generated from schema/registers/t_psyk_pers.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

[All of T_PSYK_PERS on one page](registers/t_psyk_pers.qmd): joins with the years both registers cover, sources, and where the guide uses it.

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| **`recnum`** | Contact identifier | character | join key |
| `c_psykyd` | Outpatient psychiatric service | character | code |
| `d_ambdto` | Date of outpatient visit | date | date |

<details>
<summary>All other columns (4)</summary>

| Column | Label | Type | Role |
| --- | --- | --- | --- |
| `c_perskat1` | Staff category involved in the visit (1) | character | code |
| `c_perskat2` | Staff category involved in the visit (2) | character | code |
| `c_perskat3` | Staff category involved in the visit (3) | character | code |
| `c_ydsted` | Location of the outpatient service | character | code |

- **`c_perskat1`:** Three parallel staff-category columns (c_perskat1/2/3) share the identical label on DST's page - up to three staff categories can be recorded per visit, not one per column type.
- **`c_ydsted`:** Distinguishes a home visit from an on-site visit from 2003 onward, per Sundhedsdatastyrelsen's LPR documentation (table t_pers).

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

**Worth knowing:**

- **`d_ambdto`:** Sundhedsdatastyrelsen's LPR documentation notes several visits can share the same date for the same patient - do not deduplicate by date alone when counting visits.
