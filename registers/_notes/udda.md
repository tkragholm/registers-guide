UDDA (the education register), FAIK (family income) and AKM (the labour classification module) are the three registers used to measure socioeconomic
position (SEP) following the SEPLINE (the national guideline on socioeconomic position in register research) guidelines ([Hjorth et al.
2025](https://doi.org/10.2147/CLEP.S520772)):
education, income and employment as three separate dimensions, not one
combined SEP variable. UDDF (highest completed education, history) and IND (personal income) hold the same kinds of information in
another form: education as dated spells, and income per person.

One record per person per year - updated when the education level changes.

::: {.callout-important title="`hfaudd` is not an education level - do not read the digits"}
This is the single easiest mistake to make with UDDA, and it produces wrong
numbers without any error message. There are **two different code systems**, and
they look confusingly alike:

  |                               | What it identifies                                | Example                            |
  | ----------------------------- | ------------------------------------------------- | ---------------------------------- |
  | **Education code** (`hfaudd`) | *Which* education, as a four-digit DISCED-15 code | `4272` = electrician               |
  | **Level code**                | *How long/high* the education is, two digits      | `30` = vocational, `70` = master's |

`hfaudd` is an **identifier**, not a scale. The first two digits are simply the
start of a serial number, and there is no arithmetic relationship between the
two systems. Taking `substr(hfaudd, 1, 2)` and treating it as the level is
wrong, and it fails in both directions:

- `hfaudd = 4272` is an **electrician** - vocational, level 30. Reading `42` and
  comparing it to 40 makes it a *long higher education*.
- `hfaudd = 0141` is genuinely level 40, *short cycle higher education*.
  Reading `01` (or `14`, if the column is numeric and the leading zero is gone)
  matches no level at all, so a real education becomes *missing data*.

**UDDA does not contain the level.** DST's education register holds only
`HFAUDD`, `HF_KILDE`, `HF_VFRA`, `HF_VTIL` and `INSTNR` - there is no level
column to read. The level has to come from a **lookup table** that maps each
education code to its level. See [Socioeconomic
variables](../socioeconomic-variables.qmd#education) for how to do it.
:::

<details>
<summary>How often the `substr()` shortcut is actually wrong</summary>

Tested against the full DISCED-15 list, the rule gets **58% of the 4,621 codes
right**, and 1,149 of them land in a confidently wrong category rather than in
"unknown". So it is not a rule that fails loudly on odd cases: it is right often
enough to look like it works, and wrong often enough to move real numbers.

It looks plausible because the level codes (10, 15, 20, 30, 40, 70, 90) have the
same shape as the first two digits of an education code. That resemblance is a
coincidence of how the serial numbers were assigned, not a mapping.

</details>

**`AUDD` or `UDD` - pick the right lookup.** DISCED-15 has one code for an
education that is **ongoing or interrupted** (`UDD`) and one for a **completed**
education (`AUDD`), and DST publishes format tables for both. `hfaudd` is
*højest fuldførte AUDD*, the highest **completed** education, so an `audd`
lookup is the one that fits. A `udd` table will still join - it will just match
some rows, miss others, and never tell you. Naming and paths are in [Format
tables](../formatting-tables.qmd#education-level).
