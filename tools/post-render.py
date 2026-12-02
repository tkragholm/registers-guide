#!/usr/bin/env python3
"""Tidy the rendered site (Quarto runs this after every full render).

Things Quarto cannot be configured to do:

- search.json: leave out the licence texts and the overview of registers. The
  overview's 150 tables repeat what the pages under registers/ already hold,
  and it is a fifth of the index.
- sitemap.xml: drop the pages that are not guide content (LICENSE,
  CODE_OF_CONDUCT, CONTRIBUTING) and give each page the date of the last
  commit that changed its source file, instead of the time of the render. A
  wrong lastmod teaches crawlers to ignore the field, so a page whose commit
  date is unknown (an uncommitted file, or a shallow clone) gets no lastmod.
- citation_title: Quarto fills it from the page's short sidebar title ("BEF").
  Zotero and Google Scholar should see the descriptive title that og:title
  already carries.

Runs on _site by default, or on QUARTO_PROJECT_OUTPUT_DIR when Quarto sets it.
To run it by hand after a render: python3 tools/post-render.py
"""

import json
import os
import re
import subprocess
from pathlib import Path

NOT_CONTENT = {"LICENSE.html", "CODE_OF_CONDUCT.html", "CONTRIBUTING.html"}
NOT_IN_SEARCH = NOT_CONTENT | {"register-reference.html"}
SITE_URL = "https://registerguide.org/"


def git(*args: str) -> str:
    result = subprocess.run(["git", *args], capture_output=True, text=True)
    return result.stdout.strip() if result.returncode == 0 else ""


def source_of(page: str) -> str | None:
    """The file in the repository that page (e.g. "joins.html") comes from."""
    stem = page[: -len(".html")]
    for ext in (".qmd", ".md"):
        if Path(stem + ext).is_file():
            return stem + ext
    return None


def fix_search_index(site: Path) -> None:
    path = site / "search.json"
    if not path.is_file():
        return
    entries = json.loads(path.read_text(encoding="utf-8"))
    kept = [e for e in entries if e["href"].split("#")[0] not in NOT_IN_SEARCH]
    path.write_text(json.dumps(kept, ensure_ascii=False), encoding="utf-8")


def fix_sitemap(site: Path) -> None:
    path = site / "sitemap.xml"
    if not path.is_file():
        return
    shallow = git("rev-parse", "--is-shallow-repository") != "false"
    text = path.read_text(encoding="utf-8")

    def rewrite(match: re.Match) -> str:
        block = match.group(0)
        loc = re.search(r"<loc>([^<]*)</loc>", block).group(1)
        page = loc.removeprefix(SITE_URL)
        if page in NOT_CONTENT:
            return ""
        date = ""
        source = source_of(page)
        if source and not shallow:
            date = git("log", "-1", "--format=%cI", "--", source)
        lastmod = f"    <lastmod>{date}</lastmod>\n" if date else ""
        return f"  <url>\n    <loc>{loc}</loc>\n{lastmod}  </url>\n"

    text = re.sub(r"  <url>.*?</url>\n", rewrite, text, flags=re.S)
    path.write_text(text, encoding="utf-8")


def fix_citation_titles(site: Path) -> None:
    og = re.compile(r'<meta property="og:title" content="([^"]*)">')
    cite = re.compile(r'(<meta name="citation_title" content=")[^"]*(">)')
    for path in site.rglob("*.html"):
        text = path.read_text(encoding="utf-8")
        title = og.search(text)
        if title and cite.search(text):
            path.write_text(
                cite.sub(lambda m: m.group(1) + title.group(1) + m.group(2), text, count=1),
                encoding="utf-8",
            )


def main() -> None:
    site = Path(os.environ.get("QUARTO_PROJECT_OUTPUT_DIR", "_site"))
    if site.is_dir():
        fix_search_index(site)
        fix_sitemap(site)
        fix_citation_titles(site)


if __name__ == "__main__":
    main()
