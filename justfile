@_default:
  just --list --unsorted

# Run all build-related recipes in the justfile
run-all: check-all format-md build-all

# Run all check-related recipes
check-all: check-spelling check-urls check-guide

# Regenerate the register tables, the register pages (registers/) and the variable
# index from /schema/. Run after editing YAML.
build-schema-tables:
  Rscript tools/build-schema-tables.R

# Build the search index for a LOCAL preview of "Search by meaning". The
# published site does not need this: the website build makes the index itself.
build-search-index:
  Rscript tools/build-search-index.R

# Measure how well "Search by meaning" ranks: runs the queries in
# tools/search-queries.csv through the page's own script and prints the rank of
# the expected page for each. A measurement, not a pass/fail check, and optional:
# only needed when tuning the search. Needs node.
check-search: build-search-index
  node tools/search-quality.js

# The weekly once-over: everything that can rot without the build noticing
check-weekly: check-guide check-urls check-spelling check-dst-overview

# Check coverage, reference type and open/closed against DST's register overview.
# DST wins: a disagreement means the schema is wrong. Needs network.
check-dst-overview:
  Rscript tools/check-dst-overview.R

# Check the guide itself: R code parses, functions exist, links + anchors, house style
# Sub-checks: just check-guide code | functions | links | style
check-guide check="all":
  Rscript tools/check-guide.R {{check}}

# Run every page's R code on synthetic data from the fiktive package and report
# per page: ran, failed or skipped. Generates the data on the first run; add
# --regenerate after a schema or fiktive change. One page: just run-on-fiktive joins.qmd
run-on-fiktive *args:
  Rscript tools/run-on-fiktive.R {{args}}

# Write the ggplot example figures as SVG into figures/ (needs svglite)
build-figures:
  Rscript tools/build-figures.R

# Run all build-related recipes
build-all: build-contributors build-website

# List all TODO items in the repository
list-todos:
  grep -R -n \
    --exclude="*.code-snippets" \
    --exclude-dir=.quarto \
    --exclude=justfile \
    --exclude-dir=_site \
    "TODO" *

# Install the command-line tools this project uses (macOS + Homebrew)
install:
  brew install uv lychee air      # uv (tool runner), lychee (links), air (R formatter)
  uv tool install jarl-linter     # jarl (R linter); then run `uv tool update-shell` once so ~/.local/bin is on PATH

# Install the pre-commit hooks
install-precommit:
  uvx pre-commit install
  uvx pre-commit autoupdate
  uvx pre-commit run --all-files

# Check for spelling errors in files
check-spelling:
  uvx typos --config .config/typos.toml

# Check that external URLs work (internal .qmd links: just check-guide links)
check-urls:
  lychee . \
    --config .config/lychee.toml \
    --verbose \
    --extensions md,qmd \
    --exclude "github\.com"

# Lint R code with jarl. Optional: not part of check-all or CI.
check-r:
  uvx --from jarl-linter jarl check .

# Format the docs: markdown + R code cells (panache runs air on the R)
# PINNED ON PURPOSE. Unpinned, uvx pulls the latest panache-cli, and 3.3.0
# destroys content: formatting is not idempotent, so a second run pulls a :::
# callout into the preceding list and a third flattens the block. It also
# escapes link brackets. 3.0.2 is the same version the pre-commit hook pins and
# is verified clean on this repo. Do not drop the ==3.0.2.
format-md:
  uvx --from panache-cli==3.0.2 panache format .

# Generate a Quarto include file with the contributors
build-contributors:
  Rscript tools/build-contributors-list.R register-guide/registers-guide includes/_contributors-list.qmd

# Build the website using Quarto
build-website:
  uvx --from quarto quarto render

# Build a copy of the site that opens from disk with no network, in
# _site-offline, and zip it as registerguide-offline.zip. See
# tools/offline-postprocess.py for what file:// needs.
build-offline: build-search-index
  uvx --from quarto quarto render --profile offline
  python3 tools/offline-postprocess.py
  rm -f registerguide-offline.zip
  cd _site-offline && zip -qr ../registerguide-offline.zip .

# Preview the website with automatic reload on changes
preview-website:
  uvx --from quarto quarto preview

# Check for and apply updates from the template. Review the diff: the guide has
# diverged from the template, so expect conflicts.
update-from-template:
  uvx copier update --defaults

# Check the rendered site (_site) against the size budget and run axe on five
# pages. Render first. Set CHROME_PATH to use a browser pa11y did not download.
check-site:
  python3 tools/check-site-size.py --report
  npm install --no-save --no-package-lock pa11y@10.0.0
  node tools/check-a11y.mjs
