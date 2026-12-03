Three separate DST datasets, not one register split three ways: `ftbarn`
(one row per child), `ftforael` (one row per parent-child link, up to two
per child), and `ftnaevn` (one row per person per year - the fertility-rate
**denominator**, not a birth-event table at all). All three cover
1973-2025, so they overlap with `mfr` and `mfr_nyfoedte` in time; use them
for the years those two do not reach, 1973-1996.

**DST's variable-list pages for these three give a short Danish label for
some columns and none at all for others, and no value definitions.** A few
columns are defined on DST's own documentation pages instead:
`mor_foed_adop` and `far_foed_adop` (the value set below, and
[Adoption](../family-links.qmd#adoption) in Family links), `flerfold` (1 single,
2 twin, 3 triplet, 4 quadruplet, [DST,
FLERFOLD](https://www.dst.dk/da/Statistik/dokumentation/Times/fertilitetsdatabasen/flerfold)),
and `paritet` and `medicinsk_paritet` in `ftforael` ([Pregnancy and
birth](../pregnancy-and-birth.qmd#parity-ftforael)). For the other coded columns
(`KOEN`, `LEVENDE_ELLER_DOEDFOEDT`, `CPRTYPE`, `MOR_FAR`, and more) no source
defines the values, so there is no lookup here. Confirm actual values with
`count()`/`table()` on real data before writing code that filters or recodes
on any of them.
