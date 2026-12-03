#!/usr/bin/env Rscript

# build-schema-tables.R - render the guide's register tables from the schema.
#
# Reads /schema/ and writes markdown partials to _generated/, which the .qmd
# pages pull in with {{< include >}}. Run it with `just build-schema-tables`.
#
# Why generate offline instead of an executable chunk: the site build has no R
# at all (see .github/workflows/build-website.yml), and adding one means the
# site cannot publish if an R install fails. Generating here also puts the
# tables in git, so a change to a fact shows up as a reviewable diff BEFORE it
# reaches the live site.
#
# This file may read the schema. The schema must never read this file.

source(file.path(dirname(sub("--file=", "",
  grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "..", "schema", "R", "load_schema.R"))

# Overridable so the drift check can render to a temp dir and compare.
OUT <- Sys.getenv("SCHEMA_TABLES_OUT",
                  unset = file.path(schema_root(), "..", "_generated"))
dir.create(OUT, showWarnings = FALSE, recursive = TRUE)

# The register pages and the join graph live in their own file.
source(file.path(dirname(sub("--file=", "",
  grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "schema-pages.R"), local = TRUE)

# Helpers ----------------------------------------------------------------------

md_table <- function(df, align = NULL) {
  if (!nrow(df)) return(character())
  head <- paste0("| ", paste(names(df), collapse = " | "), " |")
  rule <- paste0("| ", paste(rep("---", ncol(df)), collapse = " | "), " |")
  body <- apply(df, 1, function(r) paste0("| ", paste(r, collapse = " | "), " |"))
  c(head, rule, body)
}

# A join key is what a reader looks for first, so mark it.
col_name <- function(x) {
  if (identical(x$role, "join_key")) paste0("**`", x$name, "`**") else paste0("`", x$name, "`")
}

code_values <- function(cs) {
  if (identical(cs$enumerated, FALSE)) {
    n <- if (!is.null(cs$description)) sub("^.*?(\\d+) .*$", "\\1", cs$description) else ""
    return(paste0("Not listed here - see [DST's classification](", cs$source_url, ")"))
  }
  lk <- cs$lookup
  if (is.null(lk) || identical(lk, "unknown")) return("*not yet sourced*")
  paste(vapply(names(lk), function(k) {
    lab <- lk[[k]]$da
    if (is.null(lab)) paste0("`", k, "`") else paste0("`", k, "` ", lab)
  }, character(1)), collapse = ", ")
}

# Text that goes into markdown as it is: no emphasis, links or HTML.
md_plain <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub("([\\\\`*_\\[\\]#|])", "\\\\\\1", x)
}

# One code system as a fold: a summary with the system and its count, then one
# code and its meaning per entry. Plain HTML, no script. A system that is not
# listed (too long, or not yet sourced) says so in the fold instead.
code_system_list <- function(cid, cs) {
  title <- paste0("<code>", cid, "</code> ", html_text(cs$name %||% ""))
  lk <- cs$lookup
  if (identical(cs$enumerated, FALSE) || is.null(lk) || identical(lk, "unknown")) {
    return(c("<details class=\"rg-sys\">",
             paste0("<summary>", title, ", not listed</summary>"), "",
             code_values(cs), "", "</details>", ""))
  }
  n <- length(lk)
  entries <- unlist(lapply(names(lk), function(k) {
    lab <- lk[[k]]$da
    c(paste0("`", k, "`"), paste0(":   ", if (is.null(lab)) "\\ " else md_plain(lab)), "")
  }))
  c("<details class=\"rg-sys\">",
    paste0("<summary>", title, ", ", n, if (n == 1) " code" else " codes", "</summary>"), "",
    "::: {.rg-values}", "", entries, ":::", "", "</details>", "")
}

html_text <- function(x) gsub(">", "&gt;", gsub("<", "&lt;", gsub("&", "&amp;", x, fixed = TRUE), fixed = TRUE), fixed = TRUE)

# What one row is, in words. NULL for `unknown`.
grain_text <- function(r) {
  switch(r$one_row_per %||% "unknown",
    person                = "one row per person",
    person_reference_date = "one row per person per period",
    event_from_person     = "one row per event",
    expand_from_parent    = "several rows per record in the parent table",
    household_year        = "one row per family per year",
    NULL)
}

# Years two registers both cover ------------------------------------------------
#
# Coverage is "YYYY" or "YYYY-MM". A bare end year means the whole year and a
# bare start year the first month, so 2024 ends in December 2024 and 1985 starts
# in January 1985. Returns the overlap as text ("1985-12 to 2024"), "no overlap"
# when the ranges do not meet, or NA when either register has no documented
# range, so a caller never shows a guess.

coverage_bound <- function(x, end) {
  m <- regmatches(as.character(x), regexec("^(\\d{4})(?:-(\\d{2}))?$", as.character(x)))[[1]]
  if (length(m) != 3) return(NA_real_)
  month <- if (nzchar(m[3])) as.integer(m[3]) else if (end) 12L else 1L
  as.integer(m[2]) * 12 + month - 1
}

overlap_years <- function(a, b) {
  bounds <- list(a$coverage$from, b$coverage$from, a$coverage$to, b$coverage$to)
  if (any(vapply(bounds, is.null, logical(1)))) return(NA_character_)
  from <- c(a$coverage$from, b$coverage$from)
  to <- c(a$coverage$to, b$coverage$to)
  from_n <- vapply(from, coverage_bound, numeric(1), end = FALSE)
  to_n <- vapply(to, coverage_bound, numeric(1), end = TRUE)
  if (anyNA(c(from_n, to_n))) return(NA_character_)
  lo <- which.max(from_n)
  hi <- which.min(to_n)
  if (from_n[lo] > to_n[hi]) return("no overlap")
  paste0(from[[lo]], " to ", to[[hi]])
}

# Build one register -----------------------------------------------------------

# The body of a register's section: its columns, joins, value sets and notes.
# `with_joins = FALSE` leaves the join key and the join list out, for the
# register page, which has a table of joins of its own. `page_link` adds a link
# to the register page at the top.
register_body <- function(id, schema, with_joins = TRUE, page_link = FALSE) {
  reg <- get_register(id, schema)
  out <- character()
  if (page_link) {
    out <- c(out, paste0(
      "[All of ", toupper(id), " on one page](registers/", id, ".qmd): joins with the ",
      "years both registers cover, sources, and where the guide uses it."), "")
  }

  # 1. the columns
  cols <- data.frame(
    Column = vapply(reg$columns, col_name, character(1)),
    Label  = vapply(reg$columns, function(x) x$label$en %||% x$label$da %||% "", character(1)),
    Type   = vapply(reg$columns, function(x) x$type %||% "", character(1)),
    Role   = vapply(reg$columns, function(x) gsub("_", " ", x$role %||% ""), character(1)),
    stringsAsFactors = FALSE
  )
  # A column can start or stop inside the register's own lifetime. Show the years
  # only when they differ from the register's, so the column stays empty for the
  # ordinary case and a value in it always means "read this".
  reg_from <- as.character(reg$coverage$from %||% "")
  reg_to   <- as.character(reg$coverage$to %||% "")
  # Compared by calendar year, so "1985" counts as the register's "1985-12".
  yr <- function(x) sub("^(\\d{4}).*$", "\\1", x)
  years <- vapply(reg$columns, function(x) {
    from <- as.character(x$coverage$from %||% "")
    to   <- as.character(x$coverage$to %||% "")
    if (!nzchar(from) && !nzchar(to)) return("")
    if (yr(from) == yr(reg_from) && yr(to) == yr(reg_to)) return("")
    # " to ", not a dash: the values are themselves dashed (1985-12, 2004-Q2)
    if (!nzchar(to)) paste0("from ", from)
    else if (!nzchar(from)) paste0("until ", to)
    else paste0(from, " to ", to)
  }, character(1))
  cols$Years <- years

  # Drop the Years column from a table whose own rows are all blank. Otherwise a
  # register with one odd column gives every table an empty Years column.
  drop_empty_years <- function(d) if (all(!nzchar(d$Years))) d[setdiff(names(d), "Years")] else d

  # A full register is too long to read: LPR_A_KONTAKT alone has 53 columns. The
  # schema marks the handful a researcher actually reaches for with `key: true`,
  # and the rest fold away. Marking is editorial, so it lives in the YAML rather
  # than being guessed here.
  is_key <- vapply(reg$columns, function(x) isTRUE(x$key), logical(1))
  if (any(is_key) && !all(is_key)) {
    out <- c(out, md_table(drop_empty_years(cols[is_key, , drop = FALSE])), "",
             "<details>",
             paste0("<summary>All other columns (", sum(!is_key), ")</summary>"),
             "", md_table(drop_empty_years(cols[!is_key, , drop = FALSE])), "")
    # Caveats on the folded columns belong with them, not on the main page.
    rest_notes <- Filter(Negate(is.null), lapply(reg$columns[!is_key], function(x) {
      if (is.null(x$reader_note)) return(NULL)
      paste0("- **`", x$name, "`:** ", gsub("\\s+", " ", x$reader_note))
    }))
    if (length(rest_notes)) out <- c(out, unlist(rest_notes), "")
    out <- c(out, "</details>", "")
  } else {
    out <- c(out, md_table(drop_empty_years(cols)), "")
  }

  # Where DST publishes no labels, the English ones here are readings of the
  # column names. A reader cannot tell that from the table, so say it.
  unlabelled <- sum(vapply(reg$columns, function(x)
    grepl("gives no label", x$provenance$verified_against %||% "", fixed = TRUE), logical(1)))
  if (unlabelled > 0) {
    out <- c(out, paste0(
      "*DST publishes no labels for ", unlabelled, " of these columns. ",
      "Where the Label column is filled in anyway, it is this guide's reading of ",
      "the column name, not an official description.*"), "")
  }

  inferred <- sum(vapply(reg$columns,
    function(x) isTRUE(x$provenance$type_inferred), logical(1)))
  if (inferred > 0) {
    out <- c(out, paste0(
      "*No published source gives a data type for ", inferred, " of these ",
      nrow(cols), " columns, so the Type column is our own assumption. ",
      "Check with `sapply(class)` on a row of your own data before relying on it, ",
      "especially for code columns, which lose their leading zeros if they arrive ",
      "as numbers.*"), "")
  }

  # 2. joins - this is what "Household key - join to FAIK" used to say in a cell
  if (with_joins && length(reg$join_keys)) {
    out <- c(out, paste0("**Join key:** ",
                         paste0("`", unlist(reg$join_keys), "`", collapse = ", "), "."), "")
  }
  if (with_joins && length(reg$relationships)) {
    lines <- vapply(reg$relationships, function(r) {
      card <- gsub("_", "-", r$cardinality %||% "")
      paste0("- `", r$key, "` joins to **", toupper(r$to), "**",
             if (nzchar(card)) paste0(" (", card, ")") else "", ".")
    }, character(1))
    out <- c(out, "**Joins to other registers:**", "", lines, "")
  }

  # 3. code systems, folded away so the column table stays readable
  # Both the system a column holds now and the one it held before. A column that
  # changed classification part-way through is exactly the case a reader needs
  # warning about, so leaving the old system out of the table would hide the
  # thing the note exists to say.
  used <- unique(Filter(Negate(is.null), c(
    lapply(reg$columns, function(x) x$code_system),
    lapply(reg$columns, function(x) x$previous_code_system$id)
  )))
  if (length(used)) {
    out <- c(out,
             "<details>",
             paste0("<summary>Value sets for the coded columns (", length(used), ")</summary>"),
             "", unlist(lapply(unlist(used), function(cid) code_system_list(cid, schema$code_systems[[cid]]))))
    # A code system can carry a caveat a reader needs: which period a code set
    # is valid for, or a neighbouring system it is easily confused with.
    cs_notes <- Filter(Negate(is.null),
                       lapply(unlist(used), function(cid) {
                         cs <- schema$code_systems[[cid]]
                         if (is.null(cs$reader_note)) return(NULL)
                         paste0("- **`", cid, "`:** ", gsub("\\s+", " ", cs$reader_note))
                       }))
    if (length(cs_notes)) out <- c(out, unlist(cs_notes), "")

    # Where the values came from. An enumerated set lists its codes rather than
    # linking out, so without this the reader has no way back to the source.
    # Both links: the document itself, and the page it is published on.
    cs_src <- Filter(Negate(is.null), lapply(unlist(used), function(cid) {
      cs <- schema$code_systems[[cid]]
      if (is.null(cs$source_url)) return(NULL)
      nm <- cs$source_name %||% "source"
      line <- paste0("- **`", cid, "`:** [", nm, "](", cs$source_url, ")")
      if (!is.null(cs$source_page))
        line <- paste0(line, ", published on [", sub("^https?://([^/]+).*$", "\\1", cs$source_page),
                       "](", cs$source_page, ")")
      # The CSV is the exact list, machine-readable, no scraping needed.
      if (!is.null(cs$source_csv))
        line <- paste0(line, " ([the code list as CSV](", cs$source_csv, "))")
      paste0(line, ".")
    }))
    if (length(cs_src)) out <- c(out, "Where these values come from:", "", unlist(cs_src), "")
    out <- c(out, "</details>", "")
  }

  # 4. reader_note, NOT note. `note` is maintenance commentary for whoever
  # edits the schema (where a value came from, what the guide used to say);
  # `reader_note` is the caveat a researcher needs while reading the table.
  # Rendering both put provenance chatter on the page.
  derived <- Filter(function(x) !is.null(x$derivation), reg$columns)
  if (length(derived)) {
    lines <- unlist(lapply(derived, function(x) {
      d <- gsub("\\s+", " ", x$derivation)
      # A long formula in inline code cannot wrap, so it runs off the page and
      # under the sidebar. Give it a fenced block, which scrolls on its own.
      if (nchar(d) > 70) c(paste0("**`", x$name, "`**"), "", "```", d, "```")
      # The source may state the formula with the variable name already in it.
      else if (grepl("=", d, fixed = TRUE)) paste0("- `", d, "`")
      else paste0("- **`", x$name, "`** = ", d)
    }))
    out <- c(out, "**How it is computed:**", "", lines, "")
  }

  # Only the key columns: the folded ones already carry their notes inside the
  # <details> block, and repeating them here would undo the folding.
  shown <- if (any(is_key) && !all(is_key)) reg$columns[is_key] else reg$columns
  noted <- Filter(function(x) !is.null(x$reader_note), shown)
  if (length(noted)) {
    lines <- vapply(noted, function(x) {
      paste0("- **`", x$name, "`:** ", gsub("\\s+", " ", x$reader_note))
    }, character(1))
    out <- c(out, "**Worth knowing:**", "", lines, "")
  }

  # Drop trailing blank lines. end-of-file-fixer strips them on commit, so
  # emitting them here would put the generator and the hook in permanent
  # disagreement and the drift check would never pass.
  while (length(out) && !nzchar(out[length(out)])) out <- out[-length(out)]
  out
}

build_register <- function(id, schema = load_schema()) {
  out <- c(
    paste0("<!-- Generated from schema/registers/", id,
           ".yaml by tools/build-schema-tables.R. Do not edit by hand. -->"),
    "",
    register_body(id, schema, page_link = id %in% register_page_ids(schema))
  )
  path <- file.path(OUT, paste0(id, "-columns.md"))
  writeLines(out, path)
  cat("wrote", normalizePath(path, mustWork = FALSE), "\n")
}

# The overview table -----------------------------------------------------------
#
# It used to be maintained by hand, and drifted: it still said LPR3 started in
# March 2019 after the schema had been corrected to 2017, and gave LMDB as
# "approx. 1994+" against DST's 1995Q2. Same facts, one source.

build_overview <- function(schema = load_schema()) {
  all_ids <- sort(names(schema$registers))
  # A satellite register (a table only ever reached once a reader already
  # knows its name, from a join key or a column elsewhere) does not belong in
  # a list meant to answer "what registers exist". It stays fully in the
  # schema and fully searchable on Find a variable - see schema/README.md,
  # "Another editorial field: what belongs on the overview page".
  hidden <- Filter(function(id) isTRUE(get_register(id, schema)$hide_from_overview), all_ids)
  ids <- setdiff(all_ids, hidden)
  pages <- register_page_ids(schema)
  rows <- lapply(ids, function(id) {
    r <- get_register(id, schema)
    per <- {
      f <- as.character(r$coverage$from %||% ""); t <- as.character(r$coverage$to %||% "")
      if (!nzchar(f) && !nzchar(t)) "*not recorded*" else paste0(f, " to ", t)
    }
    keys <- vapply(Filter(function(x) isTRUE(x$key), r$columns), function(x) x$name, character(1))
    keys <- setdiff(keys, unlist(r$join_keys))
    nm <- if (!is.null(r$source_url)) paste0("[", toupper(id), "](", r$source_url, ")") else toupper(id)
    data.frame(
      Register = nm,
      `Read as` = paste0("`\"", id, "\"`"),
      `Join key` = paste0("`", paste(unlist(r$join_keys), collapse = "`, `"), "`"),
      Period = per,
      `Often used` = if (length(keys)) paste0("`", paste(head(keys, 3), collapse = "`, `"), "`") else "",
      Page = if (id %in% pages) paste0("[page](registers/", id, ".qmd){aria-label=\"", toupper(id), " page\"}") else "",
      check.names = FALSE, stringsAsFactors = FALSE
    )
  })
  out <- c(
    "<!-- Generated from schema/registers/ by tools/build-schema-tables.R. Do not edit by hand. -->",
    "", md_table(do.call(rbind, rows)))
  if (length(hidden)) {
    out <- c(out, "", paste0(
      "*", length(hidden), " further satellite/detail register",
      if (length(hidden) == 1) "" else "s",
      " exist and are fully documented, but are not listed here to keep this ",
      "table to what most projects actually need first. Look them up by name ",
      "or by column on [Find a variable](find-a-variable.qmd) instead.*"))
  }
  path <- file.path(OUT, "register-overview.md")
  writeLines(out, path)
  cat("wrote", normalizePath(path, mustWork = FALSE), "\n")
}

# The variable index ------------------------------------------------------------
#
# Every column in every register as one JSON array, for the "Find a variable"
# page. Written from the same schema as the tables, so it cannot drift from them.
# No dependency beyond base R: the strings are escaped by hand rather than
# pulling in a JSON package the loader does not otherwise need.

json_string <- function(x) {
  if (is.null(x) || length(x) == 0 || is.na(x[1])) return("null")
  x <- gsub("\\\\", "\\\\\\\\", as.character(x[1]))
  x <- gsub('"', '\\\\"', x)
  x <- gsub("[\r\n\t]+", " ", x)
  paste0('"', x, '"')
}

build_variable_index <- function(schema = load_schema()) {
  rows <- character()
  for (id in sort(names(schema$registers))) {
    r <- get_register(id, schema)
    for (cl in r$columns) {
      cov <- {
        f <- as.character(cl$coverage$from %||% ""); t <- as.character(cl$coverage$to %||% "")
        if (!nzchar(f) && !nzchar(t)) "null" else json_string(paste0(f, " to ", t))
      }
      rows <- c(rows, paste0(
        "{", paste(c(
          paste0('"name":', json_string(cl$name)),
          paste0('"register":', json_string(id)),
          paste0('"register_name":', json_string(r$name)),
          paste0('"label":', json_string(cl$label$en %||% cl$label$da)),
          paste0('"type":', json_string(cl$type)),
          paste0('"role":', json_string(cl$role)),
          paste0('"key":', if (isTRUE(cl$key)) "true" else "false"),
          paste0('"type_inferred":', if (isTRUE(cl$provenance$type_inferred)) "true" else "false"),
          paste0('"coverage":', cov),
          paste0('"code_system":', json_string(cl$code_system)),
          paste0('"note":', json_string(if (is.null(cl$reader_note)) NULL
                                        else gsub("\\s+", " ", cl$reader_note))),
          paste0('"derivation":', json_string(if (is.null(cl$derivation)) NULL
                                              else gsub("\\s+", " ", cl$derivation))),
          paste0('"derivation_source":', json_string(cl$derivation_source)),
          paste0('"superseded_by":',
                 if (is.null(cl$superseded_by)) "null"
                 else json_string(paste(unlist(cl$superseded_by), collapse = ", "))),
          paste0('"origin":', json_string(
            if (identical(cl$origin, "tooling"))
              paste0("not a DST variable - added by ", cl$added_by %||% "the conversion")
            else NULL)),
          # A column that changed classification part-way through. Without this
          # the variable finder shows only what the column holds today, and the
          # first seventeen years of an LPR2 diagnosis column are a different
          # code system with nothing to say so.
          paste0('"prev_code_system":', json_string(cl$previous_code_system$id)),
          paste0('"prev_code_until":',
                 json_string(if (is.null(cl$previous_code_system$until)) NULL
                             else as.character(cl$previous_code_system$until))),
          paste0('"guide_page":', json_string(cl$provenance$guide_page)),
          # Where this column's facts come from, so a reader can judge them
          # rather than take them on faith.
          paste0('"src_type":', json_string(cl$provenance$source_type)),
          paste0('"src_url":', json_string(cl$provenance$source_url)),
          paste0('"type_source":', json_string(
            if (is.null(cl$provenance$type_source)) NULL
            else gsub("\\s+", " ", cl$provenance$type_source))),
          paste0('"source_url":', json_string(r$source_url))
        ), collapse = ","), "}"))
    }
  }
  # assets/, not _generated/: Quarto does not copy anything under a directory
  # starting with an underscore, and this file is fetched by the browser at
  # runtime rather than included at render time.
  dir <- file.path(dirname(OUT), "assets")
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  # The value sets travel with the index. Finding out what code 5100 means is
  # the slow part of register work, and the schema already knows: without this
  # the search shows the name of the code system and leaves the reader to go
  # looking. Shipped once as a lookup rather than repeated on every column.
  cs_rows <- character()
  for (cid in sort(names(schema$code_systems))) {
    cs <- schema$code_systems[[cid]]
    vals <- "null"
    if (!is.null(cs$lookup) && !identical(cs$lookup, "unknown") && length(cs$lookup)) {
      vv <- vapply(names(cs$lookup), function(k) {
        lab <- cs$lookup[[k]]
        en <- lab$en %||% lab$da %||% ""
        da <- lab$da %||% ""
        paste0("{", paste(c(paste0('"code":', json_string(k)),
                            paste0('"en":', json_string(en)),
                            paste0('"da":', json_string(da))), collapse = ","), "}")
      }, character(1))
      vals <- paste0("[", paste(vv, collapse = ","), "]")
    }
    cs_rows <- c(cs_rows, paste0(json_string(cid), ":{", paste(c(
      paste0('"name":', json_string(cs$name)),
      paste0('"description":', json_string(gsub("\\s+", " ", cs$description %||% ""))),
      paste0('"note":', json_string(gsub("\\s+", " ", cs$reader_note %||% ""))),
      paste0('"source_url":', json_string(cs$source_url)),
      paste0('"source_page":', json_string(cs$source_page)),
      paste0('"source_csv":', json_string(cs$source_csv)),
      paste0('"source_name":', json_string(cs$source_name %||% "source")),
      paste0('"values":', vals)
    ), collapse = ","), "}"))
  }

  # Register-level facts a searcher needs the moment they find a column: how to
  # join it, whether the register is closed, and what it is. Shipped once.
  reg_rows <- character()
  for (rid in sort(names(schema$registers))) {
    r <- get_register(rid, schema)
    reg_rows <- c(reg_rows, paste0(json_string(rid), ":{", paste(c(
      paste0('"name":', json_string(r$name)),
      paste0('"description":', json_string(gsub("\\s+", " ", r$description %||% ""))),
      paste0('"join_keys":', json_string(paste(unlist(r$join_keys), collapse = ", "))),
      paste0('"coverage":', json_string(paste0(r$coverage$from %||% "?", " to ", r$coverage$to %||% "?"))),
      paste0('"timing":', json_string(gsub("_", " ", r$reference_timing %||% ""))),
      # What one row IS, spelled out. `one_row_per` is the field the schema
      # spent the most effort establishing, and a reader who has just found a
      # column needs it before anything else: it decides whether a join
      # multiplies their rows.
      paste0('"grain":', json_string(grain_text(r))),
      paste0('"scope":', json_string(r$scope)),
      paste0('"deprecated":', if (isTRUE(r$deprecated)) "true" else "false"),
      # Lets Find a variable prefer the register a reader already knows about
      # (the one on the overview page) when the same column name shows up on
      # several registers with nothing else to tell them apart.
      paste0('"hidden":', if (isTRUE(r$hide_from_overview)) "true" else "false"),
      paste0('"superseded_by":', json_string(paste(unlist(r$superseded_by), collapse = ", "))),
      paste0('"overlap_note":', json_string(if (is.null(r$overlap_note)) NULL
                                            else gsub("\\s+", " ", r$overlap_note))),
      paste0('"cadence":', json_string(r$update_cadence)),
      paste0('"page":', if (rid %in% register_page_ids(schema)) "true" else "false"),
      paste0('"coverage_from":', json_string(r$coverage$from)),
      paste0('"coverage_to":', json_string(r$coverage$to)),
      # The joins as data: target, the key on each side, cardinality and the
      # years both registers cover. A missing range gives "years":null, which
      # the page shows as "not documented".
      paste0('"relationships":', if (!length(r$relationships)) "[]" else paste0("[",
        paste(vapply(r$relationships, function(x) {
          target <- schema$registers[[x$to]]
          yrs <- if (is.null(target)) NA_character_
                 else overlap_years(r, get_register(x$to, schema))
          paste0("{", paste(c(
            paste0('"to":', json_string(x$to)),
            paste0('"key":', json_string(x$key)),
            paste0('"to_key":', json_string(x$to_key)),
            paste0('"cardinality":', json_string(
              if (is.null(x$cardinality)) NULL else gsub("_", "-", x$cardinality))),
            paste0('"years":', json_string(yrs))
          ), collapse = ","), "}")
        }, character(1)), collapse = ","), "]")),
      # Joins another register documents towards this one. Most joins are
      # written once, on the side that holds the foreign key (nearly all point
      # at BEF), so without this BEF would list a single join. A register
      # already listed above is left out.
      paste0('"joined_from":', {
        own <- vapply(r$relationships, function(x) x$to, character(1))
        inc <- list()
        for (oid in setdiff(sort(names(schema$registers)), c(rid, own))) {
          o <- get_register(oid, schema)
          for (x in Filter(function(x) identical(x$to, rid), o$relationships)) {
            inc[[length(inc) + 1]] <- paste0("{", paste(c(
              paste0('"from":', json_string(oid)),
              paste0('"key":', json_string(x$key)),
              paste0('"to_key":', json_string(x$to_key)),
              paste0('"cardinality":', json_string(
                if (is.null(x$cardinality)) NULL else gsub("_", "-", x$cardinality))),
              paste0('"years":', json_string(overlap_years(o, r)))
            ), collapse = ","), "}")
          }
        }
        paste0("[", paste(unlist(inc), collapse = ","), "]")
      }),
      paste0('"joins":', if (!length(r$relationships)) "null" else json_string(
        paste(vapply(r$relationships, function(x)
          paste0(x$key, " to ", toupper(x$to),
                 if (!is.null(x$cardinality)) paste0(" (", gsub("_", "-", x$cardinality), ")") else ""),
          character(1)), collapse = "; "))),
      paste0('"source_url":', json_string(r$source_url))
    ), collapse = ","), "}"))
  }

  # Same synonym map as the guide search. Without it the two pages behave
  # differently: "indkomst" finds nothing here while "income" does, purely
  # because of which labels happened to get translated.
  syn_path <- file.path(schema_root(), "..", ".config", "search-synonyms.yaml")
  syn <- if (file.exists(syn_path)) (yaml::yaml.load_file(syn_path)$groups %||% list()) else list()
  syn_json <- vapply(syn, function(g) paste0("[",
    paste(vapply(g, json_string, character(1)), collapse = ","), "]"), character(1))

  path <- file.path(dir, "variables.json")
  writeLines(c('{"columns": [', paste0(rows, collapse = ",\n"), "],",
               '"code_systems": {', paste0(cs_rows, collapse = ",\n"), "},",
               '"registers": {', paste0(reg_rows, collapse = ",\n"), "},",
               '"synonyms": [', paste0(syn_json, collapse = ",\n"), "]}"), path)
  cat("wrote", normalizePath(path, mustWork = FALSE), "(", length(rows), "columns )\n")
}

# Case definitions --------------------------------------------------------------
#
# One markdown partial for case-definitions.qmd, with an overview table and a
# section per definition, and one CSV of codes per definition. Each definition
# is shown as published in its validation study, never as the guide's advice.

short_ref <- function(st) {
  first <- sub(" .*$", "", trimws(strsplit(st$authors, ",")[[1]][1]))
  n_auth <- length(strsplit(st$authors, ",")[[1]])
  paste0(first, if (n_auth > 2) " et al." else if (n_auth == 2) {
    paste0(" and ", sub(" .*$", "", trimws(strsplit(st$authors, ",")[[1]][2])))
  } else "", " ", st$year)
}

study_url <- function(st) {
  if (!is.null(st$doi)) paste0("https://doi.org/", st$doi) else st$url
}

# Vancouver style, which is what Danish medical journals ask for.
full_ref <- function(st) {
  title <- gsub("\\s+", " ", trimws(st$title))
  where <- paste0(st$journal, ". ", st$year,
                  if (!is.null(st$volume)) paste0(";", st$volume) else "",
                  if (!is.null(st$issue)) paste0("(", st$issue, ")") else "",
                  if (!is.null(st$pages)) paste0(":", st$pages) else "", ".")
  paste0(st$authors, ". ", sub("\\.$", "", title), ". ", where,
         if (!is.null(st$doi)) paste0(" doi:", st$doi) else paste0(" ", st$url))
}

squash <- function(x) gsub("\\s+", " ", trimws(x))

fmt_result <- function(r) {
  est <- paste0(r$estimate, "%")
  if (!is.null(r$ci_low) && !is.null(r$ci_high)) {
    iv <- r$interval %||% "95% CI"
    est <- paste0(est, " (", iv, " ", r$ci_low, " to ", r$ci_high, ")")
  }
  est
}

# The title of a guide page, for link text. Falls back to the file name.
page_title <- function(link) {
  f <- file.path(schema_root(), "..", sub("#.*$", "", link))
  if (!file.exists(f)) return(link)
  t <- grep("^title:", readLines(f, n = 10, warn = FALSE), value = TRUE)[1]
  if (is.na(t)) return(link)
  gsub('^title:[[:space:]]*["\']?|["\']?[[:space:]]*$', "", t)
}

MEASURE_LABEL <- c(ppv = "PPV", sensitivity = "Sensitivity",
                   specificity = "Specificity", npv = "NPV")

FAMILY_LABEL <- c(lpr2_somatic = "LPR2", lpr2_psychiatric = "LPR2, psychiatry", lpr3 = "LPR3")

family_of <- function(ids, schema) {
  vapply(unlist(ids), function(r) schema$registers[[r]]$family %||% "", character(1))
}

# The DST tables of a definition, grouped by register family, each linked to
# its register page: "`lpr_adm` and `lpr_diag` (LPR2), `lpr_a_kontakt` and
# `lpr_a_diagnose` (LPR3)".
dst_tables <- function(ids, schema) {
  ids <- unlist(ids)
  fam <- family_of(ids, schema)
  groups <- vapply(unique(fam), function(f) {
    links <- paste0("[`", ids[fam == f], "`](registers/", ids[fam == f], ".qmd)")
    lab <- if (f %in% names(FAMILY_LABEL)) paste0(" (", FAMILY_LABEL[[f]], ")") else ""
    paste0(paste(links, collapse = " and "), lab)
  }, character(1))
  paste(groups, collapse = ", ")
}

# The guide's sections on what differs in LPR3. None of them is a validated
# rule, so the text says that the reader decides and reports it.
lpr3_pointer <- function(d) {
  restricted <- any(vapply(d$validation, function(v) {
    ct <- unlist(v$contact_types)
    length(ct) > 0 && !all(c("inpatient", "outpatient", "emergency") %in% ct)
  }, logical(1)))
  steps <- c("[how to read the LPR3 tables](extract-from-lpr.qmd#part-2-lpr3)",
             "[which diagnosis types LPR3 has](understand-lpr-codes.qmd#diagtype)",
             if (restricted) paste0("[how to tell an admission from other contacts, which LPR3 ",
                                    "has no field for](understand-lpr-patient-type.qmd#patienttype)"),
             "[how to check your counts across 2019](understand-lpr-transition.qmd#lpr3-spike)")
  paste0(" To use the codes in LPR3, the guide shows ",
         paste(steps[-length(steps)], collapse = ", "), " and ", steps[length(steps)],
         ". None of these steps was part of the validation, so say in your methods how ",
         "you carried the definition into LPR3.")
}

build_case_definitions <- function(schema = load_schema()) {
  # In the order of their labels, which is the order a reader scans for.
  ids <- names(schema$definitions)
  ids <- ids[order(tolower(vapply(ids, function(i) schema$definitions[[i]]$label, character(1))))]
  csv_dir <- file.path(dirname(OUT), "assets", "case-definitions")
  dir.create(csv_dir, showWarnings = FALSE, recursive = TRUE)
  diag_labels <- schema$code_systems$diagtype$lookup

  overview <- lapply(ids, function(id) {
    d <- schema$definitions[[id]]
    studies <- unique(vapply(d$validation, function(v) {
      paste0("[", short_ref(v$study), "](", study_url(v$study), ")")
    }, character(1)))
    systems <- unique(vapply(Filter(function(cl) (cl$use %||% "case") == "case", d$code_lists),
                             function(cl) toupper(sub("icd", "ICD-", cl$code_system)), character(1)))
    data.frame(
      Condition = paste0("[", d$label, "](#", id, ")"),
      Codes = paste(systems, collapse = ", "),
      `Validated in` = if (length(studies)) paste(studies, collapse = ", ") else "*no Danish validation*",
      Version = as.character(d$version),
      check.names = FALSE, stringsAsFactors = FALSE
    )
  })

  out <- c("<!-- Generated from schema/definitions/ by tools/build-schema-tables.R. Do not edit by hand. -->",
           "", md_table(do.call(rbind, overview)), "")

  for (id in ids) {
    d <- schema$definitions[[id]]
    codes <- definition_codes(id, schema)
    csv <- file.path(csv_dir, paste0(id, ".csv"))
    write.csv(codes, csv, row.names = FALSE, na = "")

    first_study <- if (length(d$validation)) d$validation[[1]]$study else NULL
    out <- c(out, paste0("### ", d$label, " {#", id, "}"), "",
             paste0("Version ", d$version, ". [Download the codes as CSV](assets/case-definitions/",
                    id, ".csv)."), "")
    lead <- if (!is.null(first_study)) {
      paste0("As published in [", short_ref(first_study), "](", study_url(first_study), "), *",
             first_study$journal, "*: ")
    } else "As published: "
    out <- c(out, paste0(lead, squash(d$summary)), "")

    # The codes, one row per list
    tbl <- data.frame(
      `Code list` = vapply(d$code_lists, function(cl) {
        lab <- cl$label
        if ((cl$use %||% "case") == "earlier_events") paste0(lab, " (earlier events only)") else lab
      }, character(1)),
      System = vapply(d$code_lists, function(cl) toupper(sub("icd", "ICD-", cl$code_system)), character(1)),
      Codes = vapply(d$code_lists, function(cl) {
        paste0("`", unlist(cl$codes), "`", collapse = ", ")
      }, character(1)),
      `As printed` = vapply(d$code_lists, function(cl) squash(cl$published_as), character(1)),
      check.names = FALSE, stringsAsFactors = FALSE
    )
    out <- c(out, md_table(tbl), "",
             "Every code also covers its sub-codes. In LPR an ICD-10 code has a D in front (`S720` is `DS720`).",
             "")
    if (any(vapply(d$code_lists, function(cl) identical(cl$use, "earlier_events"), logical(1)))) {
      out <- c(out, paste0("Lists marked *earlier events only* were used to decide whether an ",
                           "event was the first, not to find the event itself."), "")
    }

    out <- c(out, paste0("**Where these codes are at DST:** ", dst_tables(d$registers, schema),
                         ". [Extract from LPR](extract-from-lpr.qmd#fetch-diagnoses-from-lpr) ",
                         "reads them together. What the study itself searched is under ",
                         "*Data searched* below."), "")
    if (!is.null(d$lpr2_lpr3)) {
      out <- c(out, paste0("**LPR2 and LPR3:** ", squash(d$lpr2_lpr3),
                           if (any(family_of(d$registers, schema) == "lpr3")) lpr3_pointer(d)), "")
    }
    if (!is.null(d$no_danish_validation)) {
      out <- c(out, paste0("**No Danish validation study:** ", squash(d$no_danish_validation)), "")
    }

    for (v in d$validation) {
      st <- v$study
      stated <- function(x, f = identity) if (is.null(x)) "not stated" else f(x)
      dt <- stated(v$diagnosis_types, function(x) paste(vapply(unlist(x), function(t)
        paste0("`", t, "` (", tolower(sub(" - .*$", "", diag_labels[[t]]$en %||% t)), ")"),
        character(1)), collapse = ", "))
      ct <- stated(v$contact_types, function(x) paste(unlist(x), collapse = ", "))
      per <- paste0(if (identical(v$period$from, v$period$to)) v$period$from else
                      paste0(v$period$from, " to ", v$period$to), " (", v$register_version, ")")
      title <- paste0("As published in ", short_ref(st), if (!isTRUE(v$danish)) " (not Danish data)" else "")
      if (!is.null(v$label)) title <- paste0(title, ": ", v$label)
      out <- c(out, paste0("**", title, "**"), "",
               paste0("- **What was validated:** ", squash(v$validated)),
               paste0("- **Data searched:** ", squash(v$searched)),
               paste0("- **Population:** ", squash(v$population)),
               paste0("- **Period:** ", per),
               paste0("- **Diagnosis types:** ", dt),
               paste0("- **Contact types:** ", ct),
               paste0("- **Lookback for earlier events:** ", stated(v$lookback, squash)))
      if (!is.null(v$other_criteria)) out <- c(out, paste0("- **Also required:** ", squash(v$other_criteria)))
      out <- c(out, paste0("- **Reference standard:** ", squash(v$reference_standard)), "")

      list_label <- function(x) {
        x <- unlist(x)
        if (identical(x, "all")) return("All codes")
        labs <- vapply(x, function(i) {
          for (cl in d$code_lists) if (identical(cl$id, i)) return(cl$label)
          i
        }, character(1))
        paste(labs, collapse = " + ")
      }
      res <- data.frame(
        Codes = vapply(v$results, function(r) {
          lab <- list_label(r$code_list)
          if (is.null(r$subgroup)) lab else paste0(lab, ", ", squash(r$subgroup))
        }, character(1)),
        Measure = vapply(v$results, function(r) MEASURE_LABEL[[r$measure]], character(1)),
        Result = vapply(v$results, fmt_result, character(1)),
        Count = vapply(v$results, function(r) {
          if (is.null(r$confirmed) || is.null(r$total)) "" else
            paste0(format(r$confirmed, big.mark = ","), "/", format(r$total, big.mark = ","))
        }, character(1)),
        `From the paper` = vapply(v$results, function(r) squash(r$table), character(1)),
        check.names = FALSE, stringsAsFactors = FALSE
      )
      out <- c(out, md_table(res), "")
      if (!is.null(v$results_note)) out <- c(out, paste0("*", squash(v$results_note), "*"), "")
    }

    if (length(d$validation)) {
      refs <- unique(vapply(d$validation, function(v) full_ref(v$study), character(1)))
      out <- c(out, paste0("**How to cite:** ", paste(refs, collapse = " ")), "")
    }
    gp <- d$provenance$guide_page
    if (!is.null(gp)) {
      out <- c(out, paste0("**Used in this guide:** [", page_title(gp), "](", gp, ")."), "")
    }
    if (!is.null(d$reviewed)) {
      out <- c(out, paste0("*Reviewed by ", d$reviewed$by, " on ", d$reviewed$date, ".*"), "")
    }
    cat("wrote", normalizePath(csv, mustWork = FALSE), "\n")
  }

  while (length(out) && !nzchar(out[length(out)])) out <- out[-length(out)]
  path <- file.path(OUT, "case-definitions.md")
  writeLines(out, path)
  cat("wrote", normalizePath(path, mustWork = FALSE), "\n")
}

schema <- load_schema()
for (id in names(schema$registers)) build_register(id, schema)
build_overview(schema)
build_register_pages(schema)
build_join_pages(schema)
build_variable_index(schema)
if (length(schema$definitions)) build_case_definitions(schema)
