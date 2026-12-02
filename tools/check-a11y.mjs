// Runs axe (through pa11y) on five rendered pages and fails on any violation.
//
// Usage, from the repository root, after a render:
//   npm install --no-save pa11y@10.0.0
//   node tools/check-a11y.mjs
// The script serves _site itself. Set CHROME_PATH to use a browser other than
// the one pa11y downloads.
//
// Axe also reports "incomplete" checks, where it cannot decide (for example
// contrast over a gradient or a hidden panel). Those are left out: they need
// a person, not a build failure.

import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import pa11y from "pa11y";

const pages = ["index", "find-a-variable", "extract-from-lpr", "search", "about"];
const root = path.resolve("_site");
const types = { ".html": "text/html", ".js": "text/javascript", ".css": "text/css",
  ".json": "application/json", ".png": "image/png", ".svg": "image/svg+xml",
  ".woff": "font/woff", ".woff2": "font/woff2", ".ico": "image/x-icon" };

const server = http.createServer((req, res) => {
  const file = path.join(root, decodeURIComponent(new URL(req.url, "http://x").pathname));
  if (!file.startsWith(root) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) {
    res.writeHead(404).end();
    return;
  }
  res.writeHead(200, { "content-type": types[path.extname(file)] || "application/octet-stream" });
  fs.createReadStream(file).pipe(res);
});
await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
const base = `http://127.0.0.1:${server.address().port}`;

const launch = { args: ["--no-sandbox"] };
if (process.env.CHROME_PATH) launch.executablePath = process.env.CHROME_PATH;

let failed = 0;
for (const page of pages) {
  const result = await pa11y(`${base}/${page}.html`, {
    runners: ["axe"],
    standard: "WCAG2AA",
    timeout: 60000,
    chromeLaunchConfig: launch,
  });
  const errors = result.issues.filter((i) => !i.runnerExtras?.needsFurtherReview);
  console.log(`${page}: ${errors.length} violation(s)`);
  const seen = new Set();
  for (const e of errors) {
    const key = `${e.code} ${e.context.slice(0, 80)}`;
    if (seen.has(key)) continue;
    seen.add(key);
    console.log(`  ${e.code}: ${e.selector}\n    ${e.context.slice(0, 120)}`);
  }
  failed += errors.length;
}
server.close();
process.exit(failed ? 1 : 0);
