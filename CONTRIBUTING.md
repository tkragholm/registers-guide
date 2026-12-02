# Contributing

Contributions are welcome as issues and as pull requests. If you would rather
not use GitHub, the [Want to help?](https://registerguide.org/contribute.html)
page explains how to send material by email.

## Issues

If you find an error or something missing while reading the guide, open a
[new issue](https://github.com/register-guide/registers-guide/issues/new).

## Changing a page

Every page of the guide is a `.qmd` file in the root of this repository. The
file name is the page address, so `understand-lpr.html` is `understand-lpr.qmd`.
Edit the file and open a pull request.

## Adding a figure

Figures are hand-written SVG files in `figures/`, one idea per file. Copy the
closest existing file and change it. The rules that keep them looking alike:

- Colours carry meaning. Teal is data you keep or the old format, amber is new
  or needs care, blue is a marker or a break, grey is context. The values are
  the custom properties at the top of `assets/custom.scss`. Each file repeats
  them as fallbacks, `var(--teal, #0b6e5f)`, because an image loaded with
  `<img>` cannot read the page's CSS.
- Text is real text, 13 px in the `viewBox`, in the system font stack. Do not
  turn text into paths. Keep the `viewBox` about 600 units wide so the text
  stays readable on a phone.
- Strokes are 1 to 2 px. Text must have at least 4.5:1 contrast with its
  background.
- Every file has a `<title>` and a `<desc>` that say what the figure shows.
- Use made-up values only, never counts from real data.

Put the figure on the page with a caption and alternative text:

```
![Caption that says what to look at.](figures/name.svg){#fig-name fig-alt="What the figure shows, for someone who cannot see it."}
```

Refer to it in the text as `@fig-name`.

## Changing a register table

The register tables on the pages are generated from the YAML files in
`schema/`. Do not edit the files in `_generated/` or `registers/`, they are overwritten. To
correct a column label, a type or a coverage period, edit the register's file,
for example `schema/registers/bef.yaml`, and run:

```bash
just build-schema-tables
```

Commit the YAML and the regenerated files in `_generated/` and `registers/` together. Every fact
in the YAML records where it came from. If you change a value, update its
`provenance` as well, or write `unverified` if no published source states it.
`schema/README.md` explains the layout, the provenance fields and the source
types.

The schema part of `just check-guide` checks that the YAML is valid (references
resolve, types are in the allowed set, nothing is duplicated) and that the files
in `_generated/` and `registers/` are what the YAML produces. A failure on the second means the
tables were not rebuilt. Run `just check-guide schema` to run only this part.

## Without installing anything

You can change a page in the browser. Open the file on GitHub, click the pencil
icon, and GitHub makes a fork and a pull request for you. You do not need R,
git or any of the tools below.

When you open the pull request, two checks run on it automatically, also for
pull requests from a fork: Check guide (the same as `just check-guide`), Check
render (a full Quarto render, not published) and a spelling check by
pre-commit.ci. A red check does not mean
the change is rejected. A maintainer can push a fix to your branch, or tell you
what to change. If you do want to run the checks yourself, see below.

## Setting up

The tasks are in the `justfile`. Run `just` to list them. On macOS with
Homebrew, `just install` installs the command-line tools. You also need
[just](https://just.systems) and [uv](https://docs.astral.sh/uv/), and R for the
checks that run R code.

## Before opening a pull request

Run this from the root of the repository:

```bash
just check-all
```

It runs `check-spelling`, `check-urls` and `check-guide`. Please do not run
`just format-md` on the whole repository, since it can rewrite files you did not
change.

## If a check fails

`just check-spelling` runs typos. Fix the word, or add it to
`.config/typos.toml` if it is correct.

`just check-urls` runs lychee on the external links. Some sites answer slowly or
refuse automated requests, so a single failure on a link that opens in your
browser can be ignored.

`just check-guide` checks that R code blocks parse, that the functions they call
exist, that internal links and anchors resolve, that the house style is followed
and that the generated tables match `schema/`. To run one part, name it:
`just check-guide code`, `functions`, `links`, `style` or `schema`. It needs R.
The common failures are:

- A function is reported as not found, although it exists. Add its name to
  `.config/known-functions.txt` with a comment saying why. If the block is
  pseudocode, mark it ```` ```{.r .no-check} ````.
- A generated table is out of date. Run `just build-schema-tables` and commit
  the result.
- A function from a package you do not have installed is counted as "cannot be
  verified". That is a note, not an error. The check on GitHub does not install
  those packages either.

## Maintaining

This section is for whoever looks after the repository. Everything here is in
the repository: the tasks in the `justfile` and the workflows in
`.github/workflows/`.

### What runs by itself

- Every pull request: Check guide and Check render (GitHub Actions), and
  typos, gitleaks and the file hooks on pre-commit.ci. `check-guide` is not run
  on pre-commit.ci because it needs R.
- Every push to `main`: Build website renders the site and publishes it to
  GitHub Pages. It also builds the search index and the contributor list, so
  neither is committed by hand.
- Every Monday at 05:00 UTC, and on pull requests that change a page, the
  schema, the setup files in `tools/fiktive-setup/` or the runner: Run the
  guide's code on synthetic data. It runs `tools/run-on-fiktive.R` and uploads
  the per-page result. The website build reads the newest result from `main`
  and shows the date of the last passing run under each page's opening
  paragraph. Pages that fail because of a gap in `fiktive` are listed in
  `tools/fiktive-setup/known-failures.txt` and do not fail the run.
- The 1st of each month at 06:00 UTC: Monthly maintenance checks. One job
  compares the schema with DST's register overview, one checks the external
  links. Each opens a GitHub issue, or comments on the open one, only when it
  finds something.
- Dependabot opens one pull request a month for GitHub Actions updates, with
  the commit prefix `ci`. Read the release notes, check that Check guide and
  Check render are green, and merge.
- pre-commit.ci proposes hook version updates once a quarter. Autofix is off, so
  it can only report, never commit. Do not turn it on: an automatic update of
  the formatter once rewrote 24 pages on `main`.

### Weekly

Run `just check-weekly`. It runs `check-guide`, `check-urls`, `check-spelling`
and `check-dst-overview`. The last needs network and compares the coverage,
reference type and open or closed status of each register with DST's overview.
If they disagree, DST is right and the schema should change.

<!-- DRAFT for Sara: whether the weekly run is done in practice, on which day,
and what is done with the result. -->

### Monthly

Look at the issues the monthly workflow opened.

- Broken external links: fix links that return 404 or 410. A redirect needs no
  action. Timeouts are not reported, since some hosts, esundhed.dk in
  particular, are slow from GitHub's servers.
- Disagreement with DST's register overview: change the register's YAML in
  `schema/registers/` to match DST, or add a comment in the YAML saying why it
  differs on purpose, then run `just build-schema-tables`.

Close the issue when the cause is fixed. The next run opens a new one if
needed.

<!-- DRAFT for Sara: how the issues are triaged, and who is asked when a
register's facts need a second look. -->

### Review fields

A page can say who checked it and when, in its front matter:

```yaml
reviewed-by: Name
reviewed-on: 2027-03
reviewed-against: DST documentation, March 2027
```

`reviewed-on` is written `YYYY-MM` or `YYYY-MM-DD`. When a page has these
fields, one line appears under the opening paragraph, next to the code-status
line. `reviewed-against` is optional. A page without the fields shows nothing.
`reviewed-on` is the date a person checked the content against its sources. It
is not changed for typo fixes. `check-guide` warns when a `reviewed-on` date is
more than 12 months old.

<!-- DRAFT for Sara: whether pages without a review should say so ("Not yet
reviewed"), and who may be named as a reviewer. The mechanism shows nothing
until a page has the fields, so no names are filled in. The line sits in the
four includes/_code-status*.qmd files, so a page without a code-status line
cannot show it yet. -->

### Open schema questions

Facts in the schema that are inferred or have no published source are marked
`unknown` or `unverified` in their `provenance`. To list them all, run:

```bash
Rscript -e 'source("schema/R/load_schema.R"); print(unresolved(), max = 1e4)'
```

<!-- DRAFT for Sara: the maintainer keeps a private review list of these
alongside the schema. If it should be shared, say where it lives. Otherwise
this command is the shared list. -->

### Formatting

`just format-md` formats the Markdown and R code in the pages. It is pinned to
panache 3.0.2 because later versions damage the pages, and it is not a
pre-commit hook for the same reason. Run it on the files you changed and read
the diff, not on the whole repository. The formatter should be put back into
pre-commit only after a newer version has been run twice on every page without
changing the second time.

<!-- DRAFT for Sara: the earlier notes on when to put the formatter back were in
a private file. If a different condition applies, replace the sentence above. -->

### Releasing

There are no releases. A merged pull request is published by the Build website
workflow within a few minutes.
