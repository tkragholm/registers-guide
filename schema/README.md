# Register schema

A machine-readable description of the Danish registers as they are documented by
Statistics Denmark (DST): register and column names, types, join keys, code
systems, coverage periods.

## What this is, and is not

**It is** structure: what the registers *are*.

**It is not** behaviour: no distributions, base rates, correlations, effect
sizes or confounding. That belongs in a separate scenario layer built on top.
Every register and column has a stable `id` so such a layer can reference them
without this schema changing.

**It contains no data.** Metadata only: zero rows, zero people. Enumerated code
sets (sex, marital status, region) are structural facts and belong here; real
observations do not.

## Layout

```
registers/<id>.yaml      # id matches fastreg's read_register() name
families/<id>.yaml       # facts shared by several datasets, e.g. the LPR2/LPR3 boundary
code-systems/<id>.yaml   # koen, civst, reg, and later icd10, atc ...
definitions/<id>.yaml    # case definitions: codes plus the study that validated them
R/load_schema.R          # loader and query helpers
```

## Using it

```r
source("schema/R/load_schema.R")

get_register("bef")        # one register, family fields merged in
get_columns("bef")         # its columns as a data frame
get_code_system("koen")    # a code system
get_definition("hip-fracture")    # one case definition
definition_codes("hip-fracture")  # its codes as a data frame, ranges expanded
unresolved()               # every fact that is inferred or unsourced (the open questions)
```

## Provenance, not a confirmed flag

Every fact records where it came from:

```yaml
provenance:
  source_url: ...
  source_type: dst_variable_list | dst_documentation | sds_documentation | esundhed_kodeark | nomenclature | unverified | unknown
  verified_on: 2026-08-31
  verified_against: "DST variable list BEF"
  guide_page: register-reference.qmd
  credit: null
```

`esundhed_kodeark` is the strongest of these. Sundhedsdatastyrelsen publishes a
code sheet per health register, and unlike a DST variable list it gives the
value set AND a validity window for every code. That is where the fact that LPR2
code `c_kontaars` 4 meant self-inflicted injury until 1993 and suicide from 1994
comes from. It is deliberately not `dst_documentation`: these sheets are not
DST's.

`sds_documentation` is any other document from Sundhedsdatastyrelsen: the
register documentation on esundhed.dk and the pdfs on sundhedsdatastyrelsen.dk
(MFR, the cancer register, the DRG-grouped LPR3 data and others).
`dst_documentation` is kept for DST's own pages. The validator rejects
`dst_documentation` with a source URL on one of Sundhedsdatastyrelsen's hosts.

A boolean `confirmed` would blur two very different things: documented by DST,
and asserted with no published source behind it. For anyone generating synthetic
data from this, that difference decides how much weight the value carries.

**DST wins.** Where DST's documentation and the guide disagree, DST's version is
used and the guide's is recorded in a note.

### What `unverified` means

`unverified` means exactly that: no published source states this, so it is a
working assumption and should be read as one. Types are the usual case, because
DST publishes none (see below), and so is any name or label that DST's own pages
do not spell out.

Nothing in this schema is derived from data held on the DST server. Facts come
from DST's and Sundhedsdatastyrelsen's published documentation, and where those
are silent the field says `unverified` rather than being filled in from
somewhere else. Anything about your own delivery is yours to check inside your
project, with the results-export procedure for anything that leaves.


## What `coverage` means

`coverage` is **what DST documents that it holds**, dated by
`provenance.verified_on`. It is not what your project was delivered: that is a
subset chosen when the data was ordered, and no single answer is true for
everyone. Check your own extract before relying on the range.

Two DST sources give it, and they agree: the per-register variable list linked
from each register's `source_url`, and [DST's order
list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx),
a spreadsheet of every variable in every DST register with its period. The order
list is the faster one to work from - 30,921 rows covering 532 registers - and
it is what the column-level `coverage` values were filled from. Health registers
are documented separately by Sundhedsdatastyrelsen on
[esundhed.dk](https://www.esundhed.dk/Dokumentation), which is the only source
found so far that publishes **data types**.

## When the schema deviates from DST's register overview on purpose

`just check-dst-overview` compares coverage, reference type and open/closed
with [DST's register
overview](https://www.dst.dk/extranet/forskningvariabellister/Oversigt%20over%20registre.html),
and DST wins. Occasionally two DST sources disagree, and the schema follows the
other one. Record that per field, with the reason, so the check lists it as
accepted instead of failing on it every week:

```yaml
dst_overview_deviation:
  coverage.from: >-
    DST's register overview gives 1999, but DST's order list gives 2003 for
    every variable in this register (checked 2026-10-01).
```

The field names are `coverage.from`, `coverage.to`, `reference_timing`,
`deprecated` and `name`. Use it only when another DST source backs the value;
a value nobody can source is not a deviation, it is an error.

## Notes are for readers, not for maintainers

There is one note field, `reader_note`, and it renders onto the guide page. It is
for a caveat a researcher needs while reading the table: which period a code set
is valid for, or that a column is not actually a DST variable.

There is deliberately **no** field for maintenance commentary - where a value came
from, what the guide used to say, why something was decided. That belongs in
`provenance`, which is structured and queryable, or in git history. Free-text
notes about provenance drift out of date and end up contradicting the structured
fields beside them.

## Everything is written in English

The sources are Danish. The schema is not: labels, notes and derivations are
written in English so the whole thing reads as one document.

What makes that safe is `provenance.source_url` on every fact. A reader who
wants DST's own wording follows the link and finds it, so nothing is lost by
rendering it in English here.

Danish is kept in exactly two places, where it is the fact rather than a
description of one:

- `label.da` - DST's own label, beside our `label.en`.
- Code values and their Danish labels in `code-systems/`, because "Ugift" is
  what the format table says and translating it would make the lookup wrong.

## A column name can change on the way to you

`name` is the column as DST documents it. What you read may differ: LMDB is
documented as `PNR12` but arrives as `pnr`. Treat a name here as a starting
point and confirm with `colnames()`.

## What one row is, and how registers join

Four fields carry most of the weight for anything reading this schema
mechanically. They are what a consumer needs before it can place a row at all.

**`one_row_per`** is what one row IS, which is a different fact from how often
the register is refreshed. BEF is refreshed quarterly and holds one row per
person per reference date; LMDB is refreshed annually and holds one row per
dispensed prescription. Allowed values are `person`, `person_reference_date`,
`event_from_person`, `expand_from_parent`, `household_year` and `unknown`.
`unknown` is a legitimate answer and better than a guess.

**`relationships`** name the register a key joins to, the key, and the
cardinality. Where the two sides use different column names, `to_key` gives the
other one: `cancer` joins on `k_cprnr` and `lab_dm_forsker` on `patient_cpr`,
both to BEF's `pnr`.

**`code_system`** on a column names the code set it holds. A column can hold
different code sets at different times, and `previous_code_system` records that:

```yaml
code_system: icd10_sks
previous_code_system: {id: icd8, until: 1993}
```

LPR2 runs from 1977 and Denmark changed to ICD-10 in 1994, so its diagnosis
columns hold ICD-8 for the first seventeen years. Without this the schema would
describe only what a column holds today, and a consumer reading the early years
would get codes that match nothing.

**`values_from`** says where a consumer gets the real codes for a system that is
not enumerated here. `kind` is `csv`, `package` or `none`, and `none` is a real
answer: it tells a generator to stop rather than to invent. Where the values
come from a package, `dataset` and `filter` narrow it to the right branch.

## Code sets

**The value domain is what the format table publishes, not what a delivery
contains.** The format tables hold codes a given delivery may never contain:
`civst` has `9` (Uoplyst) and `reg` has `0`. A generator built from a shortened
list produces data that is too clean, and code never meets an "Uoplyst" until it
meets real data.

**Codes are version-dependent, and versions of the same thing look alike.**
`AMT_V1_KT` holds the 16 pre-2007 counties (11-14, 21-24, 31-37, 88). The
regions are 0 and 81-85, created by the 2007 reform. Mapping one onto the other
puts a county name on every region code. The same applies to `kom`: v4 is valid
from 2007, and before that the same number can mean a different municipality.
DST's municipality CSV lists both eras with no validity column, which is
recorded as `mixes_eras`.

**Small sets are enumerated, large ones are linked.** `reg` (6 codes) is listed
inline. `kom` is `enumerated: false` with a link to DST's classification and its
CSV download: transcribing 98 codes by hand is 98 chances at an error nobody
would notice. Where they are needed inline they come from the CSV, not from
prose.

**A code system is named for the form it holds, not for the classification
behind it.** `icd10` is the plain WHO code (`E119`), which the cause-of-death
registers and the cancer register hold. `icd10_sks` is the Danish form with a D
in front (`DE119`), which is what LPR holds. The D belongs to LPR and is not a
property of Danish ICD-10.

## A delivery is narrower than the register

DST's variable list describes the register; a project receives only the
variables it ordered. This schema documents what DST publishes, and a column
missing from one delivery is not deleted from it.

**Column names can come from the data processing.** DST gives both psychiatric
tables `RECNUM` and `PNR`; one delivery hands them over as `k_recnum`,
`v_recnum` and `v_cpr`, so one key ends up with three names. DST's names are
canonical here, with the delivery-specific name in a `reader_note`.

**The guide is not an independent source.** Every word of it was written from
one delivery, so when the guide and that delivery agree, that is one source and
not two. Corroboration means DST's own documentation, or a second delivery.

## Types

**DST publishes no data types.** A `type` on a DST register is therefore a
reading of the column name unless `provenance.type_source` says otherwise.

Two sources do exist. Sundhedsdatastyrelsen publishes `Format` and `Laengde` per
variable on [esundhed.dk](https://www.esundhed.dk/Dokumentation), covering LPR2,
LMDB, the death registers and the cancer register. And on the server, a SAS
format whose name starts with `$` is a character format, so the format catalogue
implies the type. It matters most for code columns stored as numbers, which lose
their leading zeros.

**A type read off data is evidence about one delivery, not about the register.**
`class()` can only be run on the columns a project ordered, so a register
documented at 40 columns may only ever get types for the 12 it received. The
rest stay inferred. The type also comes from whoever converted the SAS files to
parquet, so another project could get a different one for the same column.
`type_source` names the delivery and the date for that reason.

**Reading a type does not require taking data out.** `head(0)` returns the
column structure with zero rows, and the classes are still correct because a
table carries its types independently of its contents. `glimpse()` and `head(1)`
print real values from real records.

**An unresolved label stays `null`.** It is not guessed. A wrong guess is
invisible until someone reports a result by region.

## Validation

```r
source("schema/R/load_schema.R")
source("schema/R/validate_schema.R")
validate_schema()
```

Returns a data frame of problems with a `severity`:

- **error** - the schema is wrong. A type outside the allowed set, a duplicate
  id, a `code_system` with no file, a join key that is not one of the register's
  own columns.
- **warning** - the schema is incomplete. A relationship pointing at a register
  that has not been written yet is normal while the schema is being built out,
  and it stays visible until that file exists.

The validator lives here rather than in the consuming project, so it travels
with the schema.

## Portability

The loader depends on **base R and the `yaml` package only**. It never reads
anything from the guide; the guide reads the schema, not the other way round.
This directory can therefore be moved to its own repository unchanged.

## One field that is editorial, not factual

`key: true` on a column decides what the generated table shows. It is a
judgement call, not a fact about the register, and it lives in the schema so the
decision is reviewable in a diff rather than hidden in the generator.

It marks the handful of columns a researcher actually reaches for; everything
else folds into a `<details>` block, with its `reader_note` going along. Rule of
thumb: every column used in a code example in the guide must be marked, and a
register wants roughly four to ten.

A deprecated register still gets a normal open table. Being superseded is not
the same as being unusable: LPR2, `vnds_hist`, `sysi` and the older death
registers are each the only source for their own years, and `vnds` is still the
only migration register many projects have, because the three replacements are
so new.

## Another editorial field: what belongs on the overview page

`hide_from_overview: true` on a register keeps it out of
`register-overview.md` (the table on the "Overview of registers" page) without
removing it from the schema. Every column of a hidden register is still built
into `assets/variables.json`, so it is fully searchable on "Find a variable"
and still gets its own `<register>-columns.md` page - hiding is about the
front door, not about the content.

Set it on a register that is a satellite of a table already on the overview
page: something a reader only goes looking for once they already know, from a
join key or a column name, that it exists (`lpr_a_forloebsmarkoer`, the twenty
`mfr_markers` sub-cuts, every LPR2/PSYK table beyond `*_adm`/`*_diag`/
`*_sksopr`/`*_sksube`). Do not set it on a register that is itself a primary
source for its own population or era, even a thin one - `ftbarn`/`ftforael`/
`ftnaevn` are the only source for 1973-1996 births and stay on the overview
page despite being sparsely documented, but `mfrhjmfo` (a satellite of `mfr`
for its home-birth subset) does not need to compete for space with `mfr`
itself.

The test: would a reader scanning "what registers exist" need to see this one
to know it exists, or would they only ever arrive at it already knowing its
name? The overview page answers the first question; "Find a variable"
(`assets/variables.json`) answers the second, for every register regardless
of this flag.

## Case definitions

`definitions/<id>.yaml` holds one case definition per condition: the codes a
published study used to find the condition in the registers, and what that
study found when it checked those codes against medical records. They are
built like the register files, one fact per field and a source on every one,
so the library can grow one definition at a time.

**A definition is recorded as published, not recommended.** The page that shows
them says "as published in" and names the study. The schema records what a
paper did and found; whether those codes suit a given study is for the
researcher to judge. A condition with no published source is not added at all.

### What one file holds

```yaml
id: hip-fracture             # file name, lower case with hyphens; also the page anchor
label: Hip fracture
version: 1                   # raise by one whenever a code or a recorded result changes
summary: >-                  # one or two sentences for the reader
  ...
code_lists:                  # one or more named groups of codes
  - id: femoral-neck
    label: Fracture of the neck of femur
    code_system: icd10       # a file in code-systems/: icd10, icd8, atc, sks
    codes: [S720]            # prefixes; a range such as I60-I69 is expanded
    published_as: "DS720"    # the codes exactly as the paper prints them
    use: case                # case (default) or earlier_events
registers: [lpr_adm, lpr_diag, lpr_a_kontakt, lpr_a_diagnose]  # where the codes are at DST
lpr2_lpr3: >-                # required when the registers include LPR
  ...
validation:                  # one entry per study, or per approach in a study
  - study:
      authors: "Hjelholt TJ, Edwards NM, Vesterager JD, Kristensen PK, Pedersen AB"
      year: 2020
      title: "..."
      journal: "Clin Epidemiol"
      volume: "12"
      pages: "123-131"
      doi: "10.2147/CLEP.S238722"
    danish: true
    validated: >-            # what was checked, in one or two sentences
    searched: >-             # the data the study searched, named as in the paper
    population: >-
    period: {from: 2014, to: 2017}
    register_version: LPR2
    diagnosis_types: null    # LPR2 c_diagtype codes the study sampled; null = not stated
    contact_types: null      # inpatient / outpatient / emergency; null = not stated
    lookback: null           # how earlier events were looked for; null = not stated
    other_criteria: null     # anything else the study required, such as surgery
    reference_standard: >-
    results:
      - {code_list: femoral-neck, measure: ppv, estimate: 90, ci_low: 86, ci_high: 93,
         confirmed: 225, total: 250, table: "Table 2"}
    results_note: null       # optional: how to read the results, shown under them
no_danish_validation: null   # required text when no entry has danish: true
provenance:
  source_url: https://doi.org/10.2147/CLEP.S238722
  source_type: validation_study
  verified_on: 2026-12-02
  verified_against: >-       # the table or section each value came from
  guide_page: plan-your-study-target-trial.qmd#hip-fracture-codes
  credit: null
reviewed: null               # optional: {by: "Name", date: 2027-01-15}; shown only when set
```

**Codes are stored in the WHO form**, without the D that LPR puts in front of
ICD-10 codes, because that is the form the guide's `get_lpr_diagnoses()` takes
and the form the cause-of-death registers hold. `published_as` keeps the
paper's own spelling, so a reader can compare. The CSV built from a definition
has both: `code` (S720) and `code_lpr` (DS720).

**Every code is a prefix.** S720 means S720 and all its sub-codes. Where a paper
printed a range, the range is written as published (`I60-I69`, `E102-E108`)
and expanded when the codes are read. Both ends of a range must have the same
letters and the same number of digits.

**`use: earlier_events`** marks a list that a study used only to decide whether
an event was the first one, such as the ICD-8 codes Sundbøll et al. searched
to tell first-time from recurrent myocardial infarction. They are not part of
the case and the R helper leaves them out unless asked.

**Results are the published numbers, rounded as published.** `estimate`,
`ci_low` and `ci_high` are percentages. Quote a number (`"98.0"`) to keep a
trailing zero the paper prints. `confirmed` and `total` are the counts
behind them where the paper gives them. `table` names the table or figure the
row came from. A result that applies to the whole definition rather than one
list uses `code_list: all`, and a result for several lists pooled gives them
as a list, `code_list: [trochanteric, subtrochanteric]`. Measures are `ppv`, `sensitivity`, `specificity`
and `npv`. A result for part of the sample, such as primary diagnoses only,
names it in `subgroup`. A study reported in two parts, such as a national and a local
sample, gets one `validation` entry per part, told apart by `label`. Where a paper reports something other than a 95% confidence
interval, say so in `interval`, for example
`interval: "worst and best case scenario"`.

**The fields under `validation` describe the study, not a recommendation.**
`diagnosis_types: [A]` says the study sampled action diagnoses only. It does
not say that A is the right choice for a new study. A field the paper does not
report stays `null`, and the page shows "not stated".

**`registers` and `searched` are two different things.** `registers` lists
the tables at DST where a researcher finds the codes today, LPR2 and LPR3
alike, and the page links each to its register page. `searched` says what the
study itself searched, in the paper's own words, such as LPR or a clinical
quality database built on it. The papers do not name DST's tables, so the two
are kept apart.

**`danish: true`** means the study checked the codes in Danish registers. A
definition with no such study must say so in `no_danish_validation`, with the
reason the codes are listed anyway, so a reader never mistakes an unvalidated
list for a validated one.

**`source_type`** is `validation_study` for a paper that checked the codes
against a reference standard, and `published_definition` for one that only
published the list.

### What the validator checks

`validate_schema()` checks the definitions with the registers. It fails a
definition that has no source URL, a code that is not well formed for its
system (a D left on from LPR, a decimal point, a range whose ends differ), a
register that has no file in `registers/`, a diagnosis type that is not a
`c_diagtype` code, a result outside its own interval, or a result with no
table to find it in. It also fails a definition that has no study with
`danish: true` and no `no_danish_validation` saying so.

### The pages built from them

`just build-schema-tables` writes `_generated/case-definitions.md`, which
`case-definitions.qmd` includes, and one CSV per definition to
`assets/case-definitions/<id>.csv`. `just check-guide schema` fails when
either is out of date, as it does for the register tables.
