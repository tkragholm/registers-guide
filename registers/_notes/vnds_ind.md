VNDS was closed in February 2026 and split into `VNDS_ind`, `VNDS_ud` and `VNDS_hist`. What changed, and which to use for emigration dates, is under [VNDS](vnds.qmd).

The two new registers drop `indud_kode`: which direction the event went is now
carried by which register you are reading, so a combined series has to add the
direction back itself.
