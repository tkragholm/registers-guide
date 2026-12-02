#!/usr/bin/env python3
"""Check the rendered site (_site) against a size budget.

Exits with 1 and names each file over its budget. The budgets sit about 25 to
50 percent above the sizes at the time they were set, so normal growth passes
and a 1 MB figure or a new large dependency does not. Raise a budget here when
the growth is intended.

Usage, from the repository root, after a render:

    python3 tools/check-site-size.py          # check
    python3 tools/check-site-size.py --report # print the largest files too
"""

import gzip
import sys
from pathlib import Path

SITE = Path("_site")

# Bytes. HTML is checked as written (raw) and compressed, since GitHub Pages
# serves it compressed.
HTML_RAW = 260_000
HTML_GZIP = 60_000
HTML_RAW_OVERRIDE = {"register-reference.html": 1_100_000}
HTML_GZIP_OVERRIDE = {"register-reference.html": 200_000}

# Files fetched by the search pages and the variable finder.
FILE_BUDGET = {
    "assets/variables.json": 2_500_000,
    "assets/search-index.json": 1_100_000,
    "search.json": 2_000_000,  # 1.65 MB after post-render drops the overview page
}

IMAGE = 400_000  # any single png, jpg, svg or font file except the ones below
IMAGE_OVERRIDE = {"site_libs/bootstrap/bootstrap-icons.woff": 200_000}
SITE_TOTAL = 28_000_000


def main() -> int:
    if not SITE.is_dir():
        print("No _site folder: render the site first.")
        return 1
    failures = []
    sizes = []

    def check(name: str, size: int, limit: int, what: str) -> None:
        sizes.append((size, name))
        if size > limit:
            failures.append(f"{name}: {what} {size:,} bytes, budget {limit:,}")

    for path in sorted(SITE.rglob("*")):
        if not path.is_file():
            continue
        rel = path.relative_to(SITE).as_posix()
        data = path.read_bytes()
        if path.suffix == ".html" and "/" not in rel:
            check(rel, len(data), HTML_RAW_OVERRIDE.get(rel, HTML_RAW), "raw")
            check(rel + " (gzip)", len(gzip.compress(data)),
                  HTML_GZIP_OVERRIDE.get(rel, HTML_GZIP), "gzipped")
        elif rel in FILE_BUDGET:
            check(rel, len(data), FILE_BUDGET[rel], "raw")
        elif path.suffix in {".png", ".jpg", ".jpeg", ".svg", ".woff", ".woff2"}:
            check(rel, len(data), IMAGE_OVERRIDE.get(rel, IMAGE), "file is")

    total = sum(p.stat().st_size for p in SITE.rglob("*") if p.is_file())
    if total > SITE_TOTAL:
        failures.append(f"_site total: {total:,} bytes, budget {SITE_TOTAL:,}")

    if "--report" in sys.argv:
        for size, name in sorted(sizes, reverse=True)[:12]:
            print(f"{size:>10,}  {name}")
        print(f"{total:>10,}  _site total")

    if failures:
        print("Over budget:")
        for line in failures:
            print("  " + line)
        return 1
    print("All files within budget.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
