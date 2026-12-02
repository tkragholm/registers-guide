#!/usr/bin/env python3
"""Make the rendered offline site (_site-offline) work when opened from disk.

A browser opened on a file:// address refuses two things that a web server
allows, and the site uses both:

1. fetch() of a local file. The two JSON files read by "Search by meaning" and
   "Find a variable" are also written as scripts that set a global, which the
   pages use when they are opened from disk.
2. ES module scripts. Quarto's quarto.js imports two small modules. They are
   joined into one ordinary script and the page tags are changed to match.

Run from the repository root by `just build-offline`, after the render.
"""

import re
from pathlib import Path

SITE = Path("_site-offline")
LIB = SITE / "site_libs" / "quarto-html"

DATA = {"search-index": "RG_SEARCH_INDEX", "variables": "RG_VARIABLES"}


def write_data_scripts() -> None:
    for name, var in DATA.items():
        text = (SITE / "assets" / f"{name}.json").read_text(encoding="utf-8")
        (SITE / "assets" / f"{name}.js").write_text(f"window.{var}={text};\n", encoding="utf-8")


def as_plain_script(path: Path) -> str:
    """The module's code without `export`, wrapped to return what it exported."""
    code = path.read_text(encoding="utf-8")
    names = re.findall(r"^export (?:async )?function (\w+)", code, re.M)
    code = re.sub(r"^export ", "", code, flags=re.M)
    return "(function () {\n" + code + "\nreturn {" + ", ".join(names) + "};\n})()"


def bundle_quarto_js() -> None:
    tabsets = as_plain_script(LIB / "tabsets" / "tabsets.js")
    regions = as_plain_script(LIB / "scrollable-regions" / "scrollable-regions.js")
    main = (LIB / "quarto.js").read_text(encoding="utf-8")
    main, n = re.subn(r'^import \* as \w+ from "[^"]+";\n', "", main, flags=re.M)
    if n != 2:
        raise SystemExit(f"quarto.js has {n} imports, expected 2: update this script")
    bundled = f"const tabsets = {tabsets};\nconst scrollableRegions = {regions};\n{main}"
    (LIB / "quarto.js").write_text(bundled, encoding="utf-8")


def fix_page_tags() -> None:
    drop = re.compile(
        r'<script src="(?:\.\./)*site_libs/quarto-html/(?:tabsets/tabsets|'
        r'scrollable-regions/scrollable-regions)\.js" type="module"></script>\n?'
    )
    main = re.compile(r'(<script src="(?:\.\./)*site_libs/quarto-html/quarto\.js") type="module">')
    for page in SITE.rglob("*.html"):
        html = page.read_text(encoding="utf-8")
        new = main.sub(r"\1 defer>", drop.sub("", html))
        if new != html:
            page.write_text(new, encoding="utf-8")


if __name__ == "__main__":
    write_data_scripts()
    bundle_quarto_js()
    fix_page_tags()
