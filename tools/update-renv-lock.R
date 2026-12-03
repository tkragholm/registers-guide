#!/usr/bin/env Rscript

# update-renv-lock.R - record the R package versions the guide's code was tested
# with
#
# Finds every package the guide's runnable code loads (library(), require(),
# requireNamespace() and pkg:: in the ```r blocks that tools/run-on-fiktive.R
# runs, in the setup files in tools/fiktive-setup/, and in the runner itself),
# and writes their installed versions, with their dependencies, to renv.lock.
# The workflow .github/workflows/run-on-fiktive.yml installs from that file.
# It also writes includes/_tested-package-versions.md, the table on the
# Packages page.
#
# Run it on a machine where tools/run-on-fiktive.R passes, after installing or
# updating packages:  Rscript tools/update-renv-lock.R
#
# Needs renv. A package a page names but that is not installed here is listed
# and left out of the lock.

ROOT <- normalizePath(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."))
if (is.na(ROOT) || !dir.exists(ROOT)) ROOT <- getwd()
source(file.path(ROOT, "tools", "code-blocks.R"))
if (!requireNamespace("renv", quietly = TRUE)) stop("Install renv first: install.packages(\"renv\")")

# Packages a piece of code loads.
packages_in <- function(code) {
  code <- code[!grepl("^\\s*#", code)]
  loaded <- regmatches(code, gregexpr("(library|require|requireNamespace|loadNamespace)\\(\\s*[\"']?[A-Za-z][A-Za-z0-9.]*", code))
  loaded <- sub(".*\\(\\s*[\"']?", "", unlist(loaded))
  called <- sub("::", "", unlist(regmatches(code, gregexpr("[A-Za-z][A-Za-z0-9.]*::", code))), fixed = TRUE)
  unique(c(loaded, called))
}

# The blocks the runner runs: R blocks that are not marked dst-only or fragment.
runnable_code <- function(page) {
  blocks <- Filter(function(b) is_r_block(b$info) && !grepl("dst-only|fragment|alternative", b$info),
                   extract_blocks(readLines(page, warn = FALSE)))
  unlist(lapply(blocks, function(b) b$code))
}

pages <- list.files(ROOT, pattern = "\\.qmd$", full.names = TRUE)
by_page <- setNames(lapply(pages, function(p) packages_in(runnable_code(p))), basename(pages))
support <- c(
  unlist(lapply(list.files(file.path(ROOT, "tools", "fiktive-setup"), full.names = TRUE),
                function(f) packages_in(readLines(f, warn = FALSE)))),
  packages_in(readLines(file.path(ROOT, "tools", "run-on-fiktive.R"), warn = FALSE)),
  "yaml", # read by the schema loader
  # Used behind the scenes: gtsummary::as_hux_xlsx() stops without it
  "huxtable"
)
wanted <- sort(unique(c(unlist(by_page), support)))

# Packages that ship with R need no entry.
base <- rownames(installed.packages(priority = "base"))
wanted <- setdiff(wanted, base)
missing <- setdiff(wanted, rownames(installed.packages()))
if (length(missing)) {
  cat("Not installed here, left out of the lock: ", paste(missing, collapse = ", "), "\n", sep = "")
  wanted <- setdiff(wanted, missing)
}

renv::snapshot(project = ROOT, lockfile = file.path(ROOT, "renv.lock"), packages = wanted,
               prompt = FALSE, force = TRUE)

# Table for the Packages page: the packages that page loads, at the locked
# versions.
lock <- jsonlite::read_json(file.path(ROOT, "renv.lock"))$Packages
shown <- sort(intersect(by_page[["packages-overview.qmd"]], names(lock)))
source_of <- function(p) {
  if (identical(lock[[p]]$Source, "GitHub")) {
    paste0("GitHub, commit ", substr(lock[[p]]$RemoteSha, 1, 7))
  } else {
    lock[[p]]$Repository
  }
}
rows <- vapply(shown, function(p) sprintf("| `%s` | %s | %s |", p, lock[[p]]$Version, source_of(p)), "")
writeLines(c("| Package | Version | Source |", "|:--------|:--------|:-------|", rows),
           file.path(ROOT, "includes", "_tested-package-versions.md"))
cat("Wrote renv.lock (", length(lock), " packages) and includes/_tested-package-versions.md (", length(shown), " rows).\n", sep = "")
