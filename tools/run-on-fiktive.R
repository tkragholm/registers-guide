#!/usr/bin/env Rscript

# run-on-fiktive.R - run the guide's R code on synthetic data
#
# The about page says the code examples have been run on synthetic data from
# the fiktive package. This script is how that is checked:
#
#   1. Generate fictitious registers with fiktive, from the guide's own schema/,
#      and write them as parquet in the layout fastreg::read_register() reads
#      (<register>/year=YYYY/part-0.parquet).
#   2. Run every page's ```r blocks in order, top to bottom, the way a reader
#      would paste them into a script. Pages run in the order of the sidebar
#      (_quarto.yml), each in a fresh R session but all in one shared working
#      folder, so a file one page saves (saveRDS(x, "path/to/x.rds")) is there
#      when a later page reads it, as on a real project.
#   3. Report per page: ran, failed (first failing block and its error) or
#      skipped (with the reason).
#
# Usage:  Rscript tools/run-on-fiktive.R [page.qmd ...] [--regenerate]
#         Rscript tools/run-on-fiktive.R --export <folder>
#         just run-on-fiktive
#
# The data are generated once into _ignore/fiktive-registers/ (gitignored) and
# reused; --regenerate makes them again (needed after a schema or fiktive
# change). The shared working folder is _ignore/fiktive-work/ and is kept, so
# after one full run a single page can be run again on its own. Needs fiktive,
# fastreg, arrow and callr, plus the packages the pages themselves load.
#
# Setup files: many pages start from something the reader already has ("births
# = your mfr table", "cohort = your study population"). For those pages,
# tools/fiktive-setup/<page>.R makes that object from the synthetic registers
# and runs before the page's own blocks. A setup file only makes what the page
# says the reader has; it never changes or replaces the page's code. When a page
# uses something before it shows it (a function defined further down), the
# setup can run that block first with run_block_containing("<text in it>"),
# also from another page: run_block_containing("<text>", page = "page.qmd").
# block_code("<text>") gives the block's code, e.g. to write a file the page
# then source()s.
# When a page continues from another page in the same R session ("exposed from
# Build your study population"), the setup can run that page first with run_page_first("page.qmd"),
# or only up to the block that contains some text: up_to = "<text>".
# When a page sends the reader on to another page's block once its own code has
# run ("then go on with Step 4 on Comparison cohort"), tools/fiktive-setup/
# <page>.after.R runs after the page's blocks, with the same helpers, also when
# another setup runs the whole page with run_page_first().
#
# A run of the whole guide (no page given) also writes
# _ignore/run-on-fiktive-status.json: per page the status and the date, and the
# versions of fiktive and fastreg. The workflow in .github/workflows/
# run-on-fiktive.yml uploads it, and the "code-tested" line under each page
# (tools/page-status.lua) reads it.
#
# --export <folder> copies the synthetic registers into <folder>/registers/ and
# writes the code of the study steps (Build your study population to Export) as
# one numbered script per page, 00_setup.R first. Every script starts with
# source("00_setup.R"), so a script runs in a new session as well. It does not
# run anything.
#
# What the runner does NOT run:
#   - Pseudocode marked ```{.r .no-check} (same rule as check-guide).
#   - Blocks marked ```{.r .dst-only}: real R that needs something only DST's
#     machines have (the E: drive, DST's SAS format catalogue).
#   - Blocks marked ```{.r .alternative}: another way to do a step that the
#     example study does not use (Example B on build-study-population), which
#     would overwrite what the later steps need.
#   - Blocks marked ```{.r .fragment}: a piece of code shown on its own, such
#     as one mutate() line out of a pipeline, that is not meant to run by
#     itself. check-guide still parses both kinds.
#   - Lines that install packages (install.packages, remotes::, pak::) are
#     commented out: they need the internet and change the library, and they
#     are not what is being tested.
#   - A page stops at its first failing block, because later blocks usually
#     need the objects the failing one should have made.
#
# Synthetic data only show that the code runs and the joins match. The numbers
# it produces say nothing about the real registers.

suppressPackageStartupMessages({
  library(fiktive)
  library(callr)
})

ROOT <- normalizePath(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."))
if (is.na(ROOT) || !dir.exists(ROOT)) ROOT <- getwd()
source(file.path(ROOT, "tools", "code-blocks.R"))

DATA_DIR <- file.path(ROOT, "_ignore", "fiktive-registers")
WORK_DIR <- file.path(ROOT, "_ignore", "fiktive-work")
SETUP_DIR <- file.path(ROOT, "tools", "fiktive-setup")

# Settings for the synthetic data. Changing any of them changes the data.
SEED <- 2026
N_PEOPLE <- 2000
# From 1994: LPR2 used ICD-8 before 1994, and fiktive has no published ICD-8
# list to draw from, so earlier windows stop with a SCHEMA GAP.
FROM <- as.Date("1994-01-01")
TO <- as.Date("2023-12-31")

# Pages that are not run, and why. Keep this list short and honest: every
# entry here is a page the about page should name as an exception.
SKIP_PAGES <- c(
  "darter-index.qmd" = "DARTER only: paths and registers of the DARTER project",
  "darter-pitfalls.qmd" = "DARTER only: paths and registers of the DARTER project",
  "darter-register-paths-datastores.qmd" = "DARTER only: paths and registers of the DARTER project"
)

# The codes the guide's examples look for. fiktive draws codes evenly from the
# whole code list (all of SKS, all of ATC), so a given code almost never occurs
# and an example that looks for hip fractures would find none. After
# generating, this share of the rows in each column gets one of these codes
# instead. Nothing else in the data changes.
EXAMPLE_CODES <- list(
  diagnoses = list(
    columns = c("lpr_diag.c_diag", "lpr_a_diagnose.diag_kode", "uaf_diag.c_diag", "t_psyk_diag.c_diag"),
    codes = c("DS720", "DS721", "DE100", "DE110", "DE119", "DI210", "DI219", "DI250"), # hip fracture, diabetes, IHD
    share = 0.15
  ),
  procedures = list(
    columns = c("lpr_sksopr.c_opr", "lpr_a_procregistrering.proc_kode"),
    codes = c("KJDF10", "KJDF11", "KJDF40", "KJDF41"), # bariatric surgery, enough for the example's models
    share = 0.30
  ),
  drugs = list(
    columns = c("lmdb.atc"),
    codes = c("A10BA02", "A10BJ06", "C10AA01", "C09AA02", "N02BE01", "M01AE01"),
    share = 0.30
  )
)

# Seconds a single page may take before it counts as failed.
PAGE_TIMEOUT <- 600

# 1. Synthetic registers -------------------------------------------------------

# fastreg reads a register as a dataset partitioned by year=YYYY, like the
# converted DST deliveries. fiktive's tables have no year column, so the year of
# the row's first date column is used (rows without a date go in the last
# year of the window). DST delivers the DRG tables one file per tariff year,
# which for 2021 on is the activity year, so those use aktivitetsaar.
add_year <- function(tbl) {
  if ("year" %in% names(tbl)) return(tbl)
  if ("aktivitetsaar" %in% names(tbl)) {
    tbl$year <- as.integer(tbl$aktivitetsaar)
    return(tbl)
  }
  date_cols <- names(tbl)[vapply(tbl, inherits, logical(1), what = "Date")]
  year <- if (length(date_cols)) as.integer(format(tbl[[date_cols[1]]], "%Y")) else NA_integer_
  year[is.na(year)] <- as.integer(format(TO, "%Y"))
  tbl$year <- year
  tbl
}

generate_data <- function() {
  cat("Generating synthetic registers into ", DATA_DIR, "\n", sep = "")
  # fiktive does not download anything unless told to. The occupation list
  # (DISCO-08) and industry list (NACE) that AKM needs are public files on
  # dst.dk.
  options(fiktive.fetch_disco08 = TRUE, fiktive.fetch_nace_db07 = TRUE)
  unlink(DATA_DIR, recursive = TRUE)
  dir.create(DATA_DIR, recursive = TRUE)

  schema <- load_registers_schema(source = file.path(ROOT, "schema"))
  pop <- generate_background_population(N_PEOPLE, seed = SEED, schema = schema)

  # Every register in the schema is tried; the ones fiktive cannot make yet are
  # listed, so a page that reads one of them fails with a clear reason.
  ids <- sort(names(schema$registers))
  set.seed(SEED) # for the example codes below
  made <- character()
  not_made <- character()
  for (id in ids) {
    tbl <- tryCatch(
      generate_register(id, pop, schema, from = FROM, to = TO, seed = SEED),
      error = function(e) conditionMessage(e)
    )
    if (is.character(tbl)) {
      not_made[id] <- sub("\n.*$", "", tbl)
      next
    }
    if (nrow(tbl) == 0) {
      not_made[id] <- "fiktive made 0 rows"
      next
    }
    for (ex in EXAMPLE_CODES) {
      for (col in sub("^.*\\.", "", ex$columns[startsWith(ex$columns, paste0(id, "."))])) {
        rows <- which(stats::runif(nrow(tbl)) < ex$share)
        tbl[[col]][rows] <- sample(ex$codes, length(rows), replace = TRUE)
      }
    }
    write_register(add_year(tbl), file.path(DATA_DIR, id), format = "parquet", hive_year = TRUE)
    made <- c(made, id)
  }
  writeLines(made, file.path(DATA_DIR, "_made.txt"))
  writeLines(paste0(names(not_made), ": ", not_made), file.path(DATA_DIR, "_not_made.txt"))
  cat("Made ", length(made), " registers; fiktive cannot make ", length(not_made),
      " (see _ignore/fiktive-registers/_not_made.txt).\n", sep = "")
}

# 2. Run one page --------------------------------------------------------------

# Runs inside a fresh R process (callr), so one page's library() calls and
# objects cannot leak into the next. Returns how far the page got.
run_page_blocks <- function(blocks, setup, data_dir, work_dir, root, after = NULL) {
  Sys.setenv(LANGUAGE = "en") # error messages in English, whatever the computer's language
  setwd(work_dir)
  options(
    fastreg.project_rawdata_dir = data_dir,
    fastreg.project_workdata_dir = data_dir,
    width = 120
  )
  grDevices::pdf(NULL) # figures are drawn but not shown or saved

  run <- function(code) {
    code <- sub("^(\\s*)(install\\.packages|remotes::|pak::)", "\\1# \\2", code)
    tryCatch(
      {
        utils::capture.output(eval(parse(text = code), envir = globalenv()), type = "output")
        NULL
      },
      error = function(e) conditionMessage(e)
    )
  }

  # For setup files: the code of the block that contains `pattern`, from this
  # page or from another page; run_block_containing() runs it
  # ("get_lpr_diagnoses() is the helper from Extract from LPR").
  assign("block_code", function(pattern, page = NULL) {
    from <- blocks
    if (!is.null(page)) {
      source(file.path(root, "tools", "code-blocks.R"), local = TRUE)
      from <- extract_blocks(readLines(file.path(root, page), warn = FALSE))
    }
    hit <- Filter(function(b) any(grepl(pattern, b$code, fixed = TRUE)), from)
    if (length(hit) != 1) stop("block_code(): ", length(hit), " blocks match '", pattern, "'")
    hit[[1]]$code
  }, envir = globalenv())
  assign("run_block_containing", function(pattern, page = NULL) {
    eval(parse(text = block_code(pattern, page)), envir = globalenv())
  }, envir = globalenv())

  # For setup files: run all of another page's blocks (and its own setup) first.
  assign("run_page_first", function(page, up_to = NULL) {
    source(file.path(root, "tools", "code-blocks.R"), local = TRUE)
    other_setup <- file.path(root, "tools", "fiktive-setup", sub("\\.qmd$", ".R", page))
    if (file.exists(other_setup)) eval(parse(other_setup), envir = globalenv())
    for (b in extract_blocks(readLines(file.path(root, page), warn = FALSE))) {
      if (is_r_block(b$info) && !grepl("dst-only|fragment|alternative", b$info)) {
        eval(parse(text = b$code), envir = globalenv())
        # up_to: stop after the block that contains this text
        if (!is.null(up_to) && any(grepl(up_to, b$code, fixed = TRUE))) return(invisible())
      }
    }
    other_after <- file.path(root, "tools", "fiktive-setup", sub("\\.qmd$", ".after.R", page))
    if (file.exists(other_after)) eval(parse(other_after), envir = globalenv())
  }, envir = globalenv())

  if (!is.null(setup)) {
    err <- run(setup)
    if (!is.null(err)) {
      return(list(status = "failed", line = NA_integer_, n_ran = 0L, error = paste("setup:", err)))
    }
  }
  for (i in seq_along(blocks)) {
    err <- run(blocks[[i]]$code)
    if (!is.null(err)) {
      return(list(status = "failed", line = blocks[[i]]$start, n_ran = i - 1L, error = err))
    }
  }
  if (!is.null(after)) {
    err <- run(after)
    if (!is.null(err)) {
      return(list(status = "failed", line = NA_integer_, n_ran = length(blocks), error = paste("after:", err)))
    }
  }
  list(status = "ran", line = NA_integer_, n_ran = length(blocks), error = "")
}

run_page <- function(page) {
  lines <- readLines(file.path(ROOT, page), warn = FALSE)
  r_blocks <- Filter(function(b) is_r_block(b$info), extract_blocks(lines))
  not_run <- vapply(r_blocks, function(b) grepl("dst-only|fragment|alternative", b$info), logical(1))
  blocks <- r_blocks[!not_run]

  setup_file <- file.path(SETUP_DIR, sub("\\.qmd$", ".R", page))
  setup <- if (file.exists(setup_file)) readLines(setup_file, warn = FALSE) else NULL
  after_file <- file.path(SETUP_DIR, sub("\\.qmd$", ".after.R", page))
  after <- if (file.exists(after_file)) readLines(after_file, warn = FALSE) else NULL

  row <- function(status, n_ran = 0L, line = NA_integer_, note = "") {
    data.frame(
      page = page, status = status, blocks = length(blocks), ran = n_ran,
      not_run = sum(not_run), setup = !is.null(setup), line = line, note = note,
      stringsAsFactors = FALSE
    )
  }

  if (page %in% names(SKIP_PAGES)) return(row("skipped", note = SKIP_PAGES[[page]]))
  if (!length(blocks)) {
    return(row("skipped", note = if (any(not_run)) "only DST-only or fragment blocks" else "no R blocks"))
  }

  res <- tryCatch(
    callr::r(
      run_page_blocks,
      args = list(blocks = blocks, setup = setup, data_dir = DATA_DIR, work_dir = WORK_DIR, root = ROOT, after = after),
      timeout = PAGE_TIMEOUT
    ),
    error = function(e) {
      list(status = "failed", line = NA_integer_, n_ran = NA_integer_,
           error = paste("runner:", conditionMessage(e)))
    }
  )
  err <- gsub("\\s+", " ", res$error)
  row(res$status, n_ran = res$n_ran, line = res$line, note = substr(err, 1, 160))
}

# Pages that read what the study pages save, but sit early in the sidebar
# ("When something goes wrong"). They run after everything else, so the files
# are there on a fresh checkout too.
RUN_LAST <- c("dst-pitfalls.qmd")

# The sidebar order in _quarto.yml, so pages that save a file come before the
# pages that read it. Pages not in the sidebar (about.qmd) go last.
pages_in_order <- function() {
  yml <- readLines(file.path(ROOT, "_quarto.yml"), warn = FALSE)
  # Only the sidebar gives the reading order. The navbar, above it, lists
  # pages in menu order.
  yml <- yml[seq(grep("^  sidebar:", yml)[1], length(yml))]
  in_sidebar <- unique(regmatches(yml, regexpr("[a-z0-9-]+\\.qmd", yml)))
  all_pages <- setdiff(basename(list.files(ROOT, pattern = "\\.qmd$")), c("README.qmd", "404.qmd"))
  ordered <- c(intersect(in_sidebar, all_pages), setdiff(all_pages, in_sidebar))
  c(setdiff(ordered, RUN_LAST), intersect(RUN_LAST, ordered))
}

# Machine-readable result of a run of the whole guide, read by
# tools/page-status.lua and uploaded by the workflow. JSON is written by hand so
# that the runner needs no package for it.
json_string <- function(x) {
  x <- gsub("\\", "\\\\", x, fixed = TRUE)
  x <- gsub("\"", "\\\"", x, fixed = TRUE)
  x <- gsub("\n", "\\n", x, fixed = TRUE)
  paste0("\"", x, "\"")
}

write_status <- function(results) {
  today <- format(Sys.Date(), "%Y-%m-%d")
  # A package installed from GitHub has no release number worth showing alone,
  # so its commit is added.
  version <- function(pkg) {
    v <- as.character(utils::packageVersion(pkg))
    sha <- utils::packageDescription(pkg)$RemoteSha
    if (!is.null(sha)) v <- paste0(v, " (", substr(sha, 1, 7), ")")
    v
  }
  rows <- sprintf(
    "    {\"page\": %s, \"status\": %s, \"date\": %s}",
    vapply(results$page, json_string, ""),
    vapply(results$status, json_string, ""),
    json_string(today)
  )
  txt <- c(
    "{",
    sprintf("  \"date\": %s,", json_string(today)),
    sprintf("  \"r\": %s,", json_string(paste(R.version$major, R.version$minor, sep = "."))),
    sprintf("  \"packages\": {\"fiktive\": %s, \"fastreg\": %s},",
            json_string(version("fiktive")), json_string(version("fastreg"))),
    "  \"pages\": [",
    paste(rows, collapse = ",\n"),
    "  ]",
    "}"
  )
  writeLines(txt, file.path(ROOT, "_ignore", "run-on-fiktive-status.json"))
}

# 3. Export the study steps ------------------------------------------------------

# The pages from "Build your study population" to "Export", in sidebar order.
study_pages <- function() {
  all <- pages_in_order()
  all[match("build-study-population.qmd", all):match("export.qmd", all)]
}

# The code of a page as a reader would paste it: the same blocks the runner runs,
# with install lines commented out.
page_code <- function(page) {
  r_blocks <- Filter(function(b) is_r_block(b$info), extract_blocks(readLines(file.path(ROOT, page), warn = FALSE)))
  r_blocks <- Filter(function(b) !grepl("dst-only|fragment|alternative", b$info), r_blocks)
  lapply(r_blocks, function(b) sub("^(\\s*)(install\\.packages|remotes::|pak::)", "\\1# \\2", b$code))
}

export_study <- function(dir) {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  dir <- normalizePath(dir)
  cat("Copying the synthetic registers to ", dir, "/registers\n", sep = "")
  unlink(file.path(dir, "registers"), recursive = TRUE)
  file.copy(DATA_DIR, dir, recursive = TRUE)
  file.rename(file.path(dir, basename(DATA_DIR)), file.path(dir, "registers"))

  pages <- Filter(function(p) !p %in% names(SKIP_PAGES) && length(page_code(p)), study_pages())
  names(pages) <- sprintf("%02d_%s.R", seq_along(pages), sub("\\.qmd$", "", pages))

  writeLines(c(
    "# 00_setup.R - run this first, from this folder.",
    "# Points fastreg at the synthetic registers in registers/ and makes the",
    "# placeholder folders the pages use (path/to/..., output/, datasets/).",
    "options(",
    "  fastreg.project_rawdata_dir = normalizePath(\"registers\"),",
    "  fastreg.project_workdata_dir = normalizePath(\"registers\"),",
    "  width = 120",
    ")",
    "for (d in c(\"path/to\", \"output\", \"datasets\", \"synth_data\")) dir.create(d, recursive = TRUE, showWarnings = FALSE)",
    "links <- c(\"parquet-registers\" = \"registers\", setNames(file.path(\"registers\", list.dirs(\"registers\", recursive = FALSE, full.names = FALSE)), list.dirs(\"registers\", recursive = FALSE, full.names = FALSE)))",
    "for (nm in names(links)) {",
    "  link <- file.path(\"path/to\", nm)",
    "  if (!file.exists(link)) file.symlink(normalizePath(links[[nm]]), link)",
    "}"
  ), file.path(dir, "00_setup.R"))

  # Code of another page's block or page, for setup lines that call the
  # runner's helpers.
  block_of <- function(pattern, page) {
    blocks <- extract_blocks(readLines(file.path(ROOT, page), warn = FALSE))
    hit <- Filter(function(b) any(grepl(pattern, b$code, fixed = TRUE)), blocks)
    if (length(hit) != 1) stop("export: ", length(hit), " blocks match '", pattern, "' in ", page)
    hit[[1]]$code
  }
  # The blocks of a page up to the one that contains `up_to` (all of them when
  # it is NULL), as lines of code.
  blocks_up_to <- function(page, up_to = NULL) {
    out <- character()
    for (code in page_code(page)) {
      out <- c(out, code, "")
      if (!is.null(up_to) && any(grepl(up_to, code, fixed = TRUE))) break
    }
    out
  }
  indent_by <- function(lines, prefix) ifelse(nzchar(lines), paste0(prefix, lines), lines)
  expand_setup <- function(lines, page) {
    out <- character()
    for (ln in lines) {
      m <- regmatches(ln, regexec("^(\\s*)run_block_containing\\(\"([^\"]+)\"(?:, page = \"([^\"]+)\")?\\)\\s*$", ln, perl = TRUE))[[1]]
      f <- regmatches(ln, regexec("^(\\s*)run_page_first\\(\"([^\"]+)\"(?:, up_to = \"([^\"]+)\")?\\)\\s*$", ln, perl = TRUE))[[1]]
      if (length(m)) {
        src <- if (nzchar(m[4])) m[4] else page
        out <- c(out, indent_by(c(sprintf("# from %s:", src), block_of(m[3], src)), m[2]))
      } else if (length(f)) {
        script <- names(pages)[pages == f[3]]
        if (length(script) && !nzchar(f[4])) {
          out <- c(out, sprintf("%ssource(\"%s\")", f[2], script))
        } else {
          other_setup <- file.path(SETUP_DIR, sub("\\.qmd$", ".R", f[3]))
          earlier <- if (file.exists(other_setup)) expand_setup(readLines(other_setup, warn = FALSE), f[3]) else character()
          other_after <- file.path(SETUP_DIR, sub("\\.qmd$", ".after.R", f[3]))
          later <- if (!nzchar(f[4]) && file.exists(other_after)) expand_setup(readLines(other_after, warn = FALSE), f[3]) else character()
          out <- c(out, indent_by(c(earlier, blocks_up_to(f[3], if (nzchar(f[4])) f[4]), later), f[2]))
        }
      } else {
        out <- c(out, ln)
      }
    }
    out
  }

  for (i in seq_along(pages)) {
    page <- pages[[i]]
    setup_file <- file.path(SETUP_DIR, sub("\\.qmd$", ".R", page))
    out <- c(sprintf("# %s: the R code of %s", names(pages)[i], page), "",
      "# Sets the options and folders for this session. Safe to run again.",
      "source(\"00_setup.R\")", "")
    if (file.exists(setup_file)) {
      out <- c(out,
        "# What the page assumes you already have. The synthetic registers have no",
        "# earlier study to continue from, so this makes it.",
        expand_setup(readLines(setup_file, warn = FALSE), page), "")
    }
    for (code in page_code(page)) out <- c(out, code, "")
    after_file <- file.path(SETUP_DIR, sub("\\.qmd$", ".after.R", page))
    if (file.exists(after_file)) {
      out <- c(out, expand_setup(readLines(after_file, warn = FALSE), page), "")
    }
    writeLines(out, file.path(dir, names(pages)[i]))
  }
  cat("Wrote 00_setup.R and ", length(pages), " scripts to ", dir, "\n", sep = "")
}

# 4. Run -----------------------------------------------------------------------

args <- commandArgs(trailingOnly = TRUE)
regenerate <- "--regenerate" %in% args
export_at <- match("--export", args)
export_dir <- if (!is.na(export_at)) args[export_at + 1L] else NULL
if (!is.na(export_at) && (is.na(export_dir) || startsWith(export_dir, "--"))) {
  stop("--export needs a folder: --export <folder>")
}
args <- if (is.na(export_at)) args else args[-c(export_at, export_at + 1L)]
pages <- setdiff(args, "--regenerate")
all_pages <- !length(pages)
if (all_pages) pages <- pages_in_order()

if (regenerate || !file.exists(file.path(DATA_DIR, "_made.txt"))) generate_data()

# Folders the pages save into: saveRDS(x, "path/to/x.rds"), output/, datasets/.
for (d in c("path/to", "output", "datasets", "synth_data")) {
  dir.create(file.path(WORK_DIR, d), recursive = TRUE, showWarnings = FALSE)
}
# Pages that open the parquet files themselves use placeholder folders:
# "path/to/parquet-registers/<register>/" or "path/to/<register>/". Point both
# at the synthetic registers.
links <- c("parquet-registers" = DATA_DIR)
for (id in readLines(file.path(DATA_DIR, "_made.txt"))) links[id] <- file.path(DATA_DIR, id)
for (nm in names(links)) {
  link <- file.path(WORK_DIR, "path/to", nm)
  if (!file.exists(link)) file.symlink(links[[nm]], link)
}

if (!is.null(export_dir)) {
  export_study(export_dir)
  quit(status = 0)
}

results <- do.call(rbind, lapply(pages, function(p) {
  cat("Running ", p, " ...\n", sep = "")
  run_page(p)
}))

cat("\n")
print(results[, c("page", "status", "blocks", "ran", "not_run", "setup", "line", "note")],
      right = FALSE, row.names = FALSE)
cat("\n", sum(results$status == "ran"), " ran, ",
    sum(results$status == "failed"), " failed, ",
    sum(results$status == "skipped"), " skipped.\n", sep = "")

write.csv(results, file.path(ROOT, "_ignore", "run-on-fiktive.csv"), row.names = FALSE)
if (all_pages) write_status(results)

# Pages that fail because of something outside the guide (a register fiktive
# cannot make yet) are listed in tools/fiktive-setup/known-failures.txt, one
# "page.qmd: reason" per line. They are reported but do not fail the run, and a
# listed page that passes is reported so that it can be taken off the list.
known_file <- file.path(SETUP_DIR, "known-failures.txt")
known <- if (file.exists(known_file)) sub(":.*$", "", grep("^[a-z0-9-]+\\.qmd:", readLines(known_file, warn = FALSE), value = TRUE)) else character()
failed <- results$page[results$status == "failed"]
if (length(setdiff(failed, known)) == 0 && length(failed)) cat("All failures are listed in known-failures.txt.\n")
now_ok <- intersect(known, results$page[results$status == "ran"])
if (length(now_ok)) cat("Passing now, remove from known-failures.txt: ", paste(now_ok, collapse = ", "), "\n", sep = "")
if (length(setdiff(failed, known))) quit(status = 1)
