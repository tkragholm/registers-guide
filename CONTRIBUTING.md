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

## Changing a register table

The register tables on the pages are generated from the YAML files in
`schema/`. Do not edit the files in `_generated/`, they are overwritten. To
correct a column label, a type or a coverage period, edit the register's file,
for example `schema/registers/bef.yaml`, and run:

```bash
just build-schema-tables
```

Commit the YAML and the regenerated files in `_generated/` together. Every fact
in the YAML records where it came from. If you change a value, update its
`provenance` as well, or write `unverified` if no published source states it.
`schema/README.md` explains the layout, the provenance fields and the source
types.

The schema part of `just check-guide` checks that the YAML is valid (references
resolve, types are in the allowed set, nothing is duplicated) and that the files
in `_generated/` are what the YAML produces. A failure on the second means the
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
