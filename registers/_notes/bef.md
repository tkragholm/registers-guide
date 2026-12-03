Status register - one snapshot per person per reference time point. Delivered
**quarterly since 2008** (March, June, September, December); before 2008
December only. Whether `year == 2020` corresponds to a particular reference time
point depends on the project convention - confirm in your project guide. A
person is in a file only if they were alive and living in Denmark on that file's
reference date, so someone who dies after that date is still in the file - use
DOD (the register of deaths) to determine whether a person was alive on a specific date.
The parent links (`mor_id`, `far_id`) are used on [Family
links](../family-links.qmd), and immigrant status and country of origin
(`ie_type`, `opr_land`) on [Immigrants and
descendants](../immigrants-and-descendants.qmd).

BEF **cannot on its own** answer whether a person was resident in Denmark on a
given date: between two snapshots people can both leave and come back. To decide
residence on an index date, combine BEF with VNDS - see [Build your study
population: the source population](../build-study-population.qmd#step-1).

BEF does **not** contain date of death. Use DOD (`doddato`) for censoring, not
DODSAARS (the cause of death register, 1970-2001), which stops in 2001 (see [DOD](dod.qmd)). DST's own documentation:
[statistikdokumentation/befolkningen
→](https://www.dst.dk/da/Statistik/dokumentation/statistikdokumentation/befolkningen).
