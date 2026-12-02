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

The register tables are generated from the YAML files in `schema/`. To change a
table, edit the YAML and run `just build-schema-tables`. Commit the YAML and the
regenerated files in `_generated/` together.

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
`just check-guide code`, `functions`, `links`, `style` or `schema`.
