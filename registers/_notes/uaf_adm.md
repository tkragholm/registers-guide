A contact that had not ended is not in `lpr_adm` or `lpr_diag`. It is in the
open-contact tables, filed by the year it started and repeated in each later
year while it stays open. Join `uaf_adm` to `uaf_diag` on `recnum` within the
same year, and read [Understand LPR](../understand-lpr-open-contacts.qmd#lpr2-open-contacts)
before you combine them with `lpr_adm`.
