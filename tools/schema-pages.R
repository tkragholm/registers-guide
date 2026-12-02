# schema-pages.R - one page per register, written from the schema.
#
# Sourced by build-schema-tables.R, which defines md_table, register_body,
# overlap_years and grain_text. Pages go to registers/<id>.qmd, where Quarto
# renders them at registerguide.org/registers/<id>.html. They are committed,
# like _generated/, so a change to a fact shows up as a diff.

# A register gets a page when it has a description and at least this many
# columns. Below that the page would hold a name, a key and not much else.
PAGE_MIN_COLUMNS <- 5

REPO_ROOT <- normalizePath(file.path(schema_root(), ".."), mustWork = FALSE)

# Overridable so the drift check can write to a temp dir and compare.
PAGES_OUT <- Sys.getenv("SCHEMA_PAGES_OUT", unset = file.path(REPO_ROOT, "registers"))

register_page_ids <- function(schema) {
  ids <- sort(names(schema$registers))
  Filter(function(id) {
    r <- get_register(id, schema)
    nzchar(r$description %||% "") && length(r$columns) >= PAGE_MIN_COLUMNS
  }, ids)
}

# The title of a guide page, read from its front matter.
guide_page_title <- function(file) {
  path <- file.path(REPO_ROOT, file)
  if (!file.exists(path)) return(NA_character_)
  hdr <- head(readLines(path, warn = FALSE), 12)
  t <- grep("^title:", hdr, value = TRUE)[1]
  if (is.na(t)) return(NA_character_)
  gsub("^[\"']|[\"']\\s*$", "", sub("^title:\\s*", "", t))
}

cell <- function(x) gsub("\\|", "\\\\|", x)

# A register's name as a link to its page when it has one, else plain code.
register_ref <- function(id, pages, prefix = "") {
  if (id %in% pages) paste0("[", toupper(id), "](", prefix, id, ".qmd)")
  else paste0("`", id, "`")
}

join_key_text <- function(x) {
  k <- x$key
  if (!is.null(x$to_key) && tolower(x$to_key) != tolower(k)) paste0("`", k, "` and `", x$to_key, "`")
  else paste0("`", k, "`")
}

first_sentence <- function(x, max = 170) {
  x <- gsub("\\s+", " ", x)
  s <- sub("^(.*?[.!?])(\\s.*)?$", "\\1", x, perl = TRUE)
  if (nchar(s) > max) s <- paste0(substr(s, 1, max - 3), "...")
  s
}

SOURCE_LABEL <- c(
  dst_variable_list = "DST's variable list",
  dst_documentation = "DST's documentation",
  sds_documentation = "Sundhedsdatastyrelsen's documentation",
  esundhed_kodeark = "a Sundhedsdatastyrelsen code sheet",
  nomenclature = "the classification itself",
  unverified = "no published source (unverified)",
  unknown = "no source recorded"
)

register_page <- function(id, schema, pages) {
  reg <- get_register(id, schema)
  up <- "../"

  # Front matter. The title is the register id, which is what people search for.
  desc <- gsub("\"", "'", first_sentence(reg$description))
  out <- c(
    "---",
    paste0("title: \"", toupper(id), "\""),
    paste0("subtitle: \"", gsub("\"", "'", reg$name), "\""),
    paste0("pagetitle: \"", toupper(id), " register: columns, joins and years covered\""),
    paste0("description: \"", desc, "\""),
    "---",
    "",
    paste0("<!-- Generated from schema/registers/", id,
           ".yaml by tools/build-schema-tables.R. Do not edit by hand. -->"),
    "",
    paste0("This page is generated from the schema and describes the register as ",
           "documented, not your delivery. See [Overview of registers](", up,
           "register-reference.qmd) for all registers, or [search the ",
           "columns of ", toupper(id), "](", up, "find-a-variable.html?register=", id, ")."),
    "",
    gsub("\\s+", " ", reg$description),
    ""
  )

  # At a glance
  per <- if (is.null(reg$coverage$from) && is.null(reg$coverage$to)) "not documented"
         else paste0(reg$coverage$from %||% "?", " to ", reg$coverage$to %||% "?")
  rows <- list(
    c("Read as", paste0("`read_register(\"", id, "\")`")),
    c("Held by", if (identical(reg$scope, "sds")) "Sundhedsdatastyrelsen, not DST" else "Statistics Denmark (DST)"),
    c("One row is", grain_text(reg) %||% "not documented"),
    c("Join key", if (length(reg$join_keys)) paste0("`", paste(unlist(reg$join_keys), collapse = "`, `"), "`") else "not documented"),
    c("Documented years", per),
    c("Refreshed", paste(Filter(nzchar, c(gsub("_", " ", reg$update_cadence %||% ""),
                                          gsub("_", " ", reg$reference_timing %||% ""))), collapse = ", ")),
    c("Source", if (!is.null(reg$source_url)) paste0("[variable list](", reg$source_url, ")") else "not recorded")
  )
  rows <- Filter(function(r) nzchar(r[2]), rows)
  out <- c(out, md_table(data.frame(Field = vapply(rows, `[`, "", 1),
                                    Value = vapply(rows, `[`, "", 2), stringsAsFactors = FALSE)), "")
  if (isTRUE(reg$deprecated)) {
    out <- c(out, paste0("::: {.callout-warning}\nThis register is closed",
      if (length(reg$superseded_by)) paste0(" and replaced by ",
        paste(vapply(unlist(reg$superseded_by), register_ref, "", pages = pages), collapse = ", ")) else "",
      ". Check that it still covers your period.\n:::"), "")
  }
  if (!is.null(reg$overlap_note)) {
    out <- c(out, paste0("::: {.callout-note}\n", gsub("\\s+", " ", reg$overlap_note), "\n:::"), "")
  }

  # Joins
  out <- c(out, "## Joins", "")
  years_text <- function(y) if (is.na(y)) "not documented" else y
  if (length(reg$relationships)) {
    d <- do.call(rbind, lapply(reg$relationships, function(x) {
      target <- schema$registers[[x$to]]
      data.frame(
        `Joins to` = register_ref(x$to, pages),
        Key = join_key_text(x),
        Cardinality = gsub("_", "-", x$cardinality %||% "not documented"),
        `Years both cover` = years_text(if (is.null(target)) NA_character_
                                        else overlap_years(reg, get_register(x$to, schema))),
        check.names = FALSE, stringsAsFactors = FALSE)
    }))
    out <- c(out, md_table(d), "")
  } else {
    out <- c(out, "No join is written on this register.", "")
  }
  own <- vapply(reg$relationships, function(x) x$to, character(1))
  inc <- list()
  for (oid in setdiff(sort(names(schema$registers)), c(id, own))) {
    o <- get_register(oid, schema)
    for (x in Filter(function(x) identical(x$to, id), o$relationships)) {
      inc[[length(inc) + 1]] <- data.frame(
        `Documented on` = register_ref(oid, pages),
        Key = join_key_text(x),
        Cardinality = gsub("_", "-", x$cardinality %||% "not documented"),
        `Years both cover` = years_text(overlap_years(o, reg)),
        check.names = FALSE, stringsAsFactors = FALSE)
    }
  }
  if (length(inc)) {
    out <- c(out, "<details>",
             paste0("<summary>Joins documented on ", length(inc), " other register",
                    if (length(inc) == 1) "" else "s", "</summary>"), "",
             md_table(do.call(rbind, inc)), "", "</details>", "")
  }
  out <- c(out, paste0(
    "The schema lists the joins that someone has written down. A join that is ",
    "missing here may still work. The years are the overlap of the two documented ",
    "coverage ranges."), "")

  # Columns
  # Links in the schema's notes are written from the site root. The page sits
  # one folder down.
  body <- gsub("\\]\\((?!\\.\\./|https?:|#|/)([^)[:space:]]+\\.qmd)", "](../\\1",
               register_body(id, schema, with_joins = FALSE), perl = TRUE)
  out <- c(out, "## Columns", "", body, "")

  # Where the guide uses it
  # One row per use: the page, and the column when the use is a column's.
  uses <- data.frame(file = character(), col = character(), stringsAsFactors = FALSE)
  add_use <- function(g, col = "") {
    if (!is.null(g)) uses[nrow(uses) + 1, ] <<- list(sub("#.*$", "", g), col)
  }
  add_use(reg$provenance$guide_page)
  for (x in reg$relationships) add_use(x$provenance$guide_page)
  for (cl in reg$columns) add_use(cl$provenance$guide_page, cl$name)
  files <- unique(uses$file)
  files <- files[file.exists(file.path(REPO_ROOT, files))]
  # The general column table comes last: the specific pages are the news.
  files <- files[order(files == "register-reference.qmd", files)]
  gp <- setNames(lapply(files, function(f) unique(uses$col[uses$file == f & nzchar(uses$col)])), files)
  if (length(gp)) {
    lines <- vapply(names(gp), function(f) {
      cols <- unique(gp[[f]])
      ttl <- guide_page_title(f) %||% f
      paste0("- [", ttl, "](", up, f, ")",
             if (length(cols) && length(cols) <= 8) paste0(": ", paste0("`", cols, "`", collapse = ", "))
             else if (length(cols)) paste0(": ", length(cols), " columns"), ".")
    }, character(1))
    out <- c(out, "## Where the guide uses it", "", lines, "")
  }

  # Sources
  src <- table(vapply(reg$columns, function(x) x$provenance$source_type %||% "unknown", ""))
  src_lines <- vapply(names(src), function(k)
    paste0(src[[k]], " from ", SOURCE_LABEL[[k]] %||% k), "")
  dates <- sort(unique(as.character(unlist(lapply(reg$columns, function(x) x$provenance$verified_on)))))
  out <- c(out, "## Sources and verification", "",
           paste0("Column facts: ", paste(src_lines, collapse = "; "), ". ",
                  if (length(dates)) paste0("Checked against the source between ", dates[1], " and ",
                                            dates[length(dates)], ". ") else "",
                  "Nothing here comes from data. Where the source is silent, the field says unverified."),
           "")
  while (length(out) && !nzchar(out[length(out)])) out <- out[-length(out)]
  out
}

build_register_pages <- function(schema = load_schema()) {
  pages <- register_page_ids(schema)
  dir.create(PAGES_OUT, showWarnings = FALSE, recursive = TRUE)
  for (id in pages) writeLines(register_page(id, schema, pages), file.path(PAGES_OUT, paste0(id, ".qmd")))
  cat("wrote", length(pages), "register pages to", normalizePath(PAGES_OUT, mustWork = FALSE), "\n")
}
