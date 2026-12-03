One row per migration event per person.

::: {.callout-warning}
**`VNDS` was closed in February 2026 and split into three registers**
(`VNDS_ind`, `VNDS_ud`, `VNDS_hist`, each described on its own page). It is still documented
here because it is the only migration register many projects have: a delivery
made before the split will not contain the replacements.

Check `colnames()` or your project's register list to see which you have. If you
have both, use the new ones and do not mix them with `VNDS`, or you will count
the same migration twice. For emigration dates used in censoring, combine
`VNDS_ud` (2005+) and `VNDS_hist` (1973-2004) in place of the old `VNDS`.
:::

<details>
<summary>What the three replacement registers are, and why DST split them</summary>

- **`VNDS_ind`:** immigrations to Denmark from 2005 onwards.
- **`VNDS_ud`:** emigrations from Denmark from 2005 onwards.
- **`VNDS_hist`:** historical migrations 1973-2004, no longer updated.

The split reduces duplicates that arose because immigration and emigration data
came from different sources over the years. The earliest data is now frozen in
the historical register. Source: [DST notice, 19 February
2026](https://www.dst.dk/da/TilSalg/data-til-forskning/nyt-og-meddelelser/2026/VNDS).

</details>

Use: `filter(indud_kode == "U")` → `min(haend_dato)` per pnr for first
emigration date. Non-emigrants do not appear in VNDS with a "U" event and get
`emigration_date = NA`.
