# case-control.qmd uses pool, demographics and vnds_ev from Comparison cohort
# (Steps 1 and 2), in the same R session. The manual loop page runs those steps
# first and then saves the cohort with Step 4, as the full Comparison cohort
# chain does, so later pages read the same full_cohort.rds.
run_page_first("comparison-cohort-manual-loop.qmd")
