# case-codes-on-pages.R - do the pages type a case definition's codes right?
#
# Some pages type the codes of a case definition into their examples, such as
# OUTCOME_CODES <- c("S720", "S721", "S722") for hip fracture, or name them in
# the text. This check finds every such list on the guide's pages and fails
# when it differs from the definition in schema/definitions/, or when a page
# names another version of the definition than the current one.
#
# Sourced by tools/check-guide.R, which provides ROOT, qmd_files(), rel(),
# header() and fail(). Run it alone with: just check-guide schema

# The definitions whose codes pages type by hand, each with the ICD-10
# category its codes start with. Every code from that category on a page is
# read as part of the page's list for the definition.
PAGE_CODE_DEFINITIONS <- c("hip-fracture" = "S72")

# The codes of category `cat` (e.g. "S72") in a piece of text, in the forms
# the pages use: S720, DS720, S72.0, a range S72.0-S72.2 or S72.0 to S72.2, a
# character class "^DS72[012]", and the bare category quoted as a pattern,
# "^DS72", which takes all of S72. `listed` is TRUE when the text gives a list
# rather than one code as an example.
codes_in_text <- function(text, cat, code_line = FALSE) {
  code <- paste0("(?<![A-Z0-9])D?", cat, "\\.?([0-9])")
  found <- character()
  pick <- function(pattern) {
    m <- regmatches(text, gregexpr(pattern, text, perl = TRUE))[[1]]
    lapply(m, function(x) regmatches(x, regexec(pattern, x, perl = TRUE))[[1]])
  }
  ranges <- pick(paste0(code, "\\s*(?:-|\u2013|to)\\s*D?", cat, "\\.?([0-9])"))
  for (r in ranges) {
    found <- c(found, paste0(cat, seq(as.integer(r[2]), as.integer(r[3]))))
  }
  classes <- pick(paste0("(?<![A-Z0-9])D?", cat, "\\[([0-9-]+)\\]"))
  for (cl in classes) {
    digits <- cl[2]
    while (grepl("[0-9]-[0-9]", digits)) {
      m <- regmatches(digits, regexec("([0-9])-([0-9])", digits))[[1]]
      digits <- sub(m[1], paste(seq(as.integer(m[2]), as.integer(m[3])), collapse = ""),
                    digits, fixed = TRUE)
    }
    found <- c(found, paste0(cat, strsplit(digits, "")[[1]]))
  }
  singles <- vapply(pick(code), function(x) x[2], character(1))
  found <- c(found, if (length(singles)) paste0(cat, singles))
  whole <- grepl(paste0("[\"']\\^?D?", cat, "[\"']"), text, perl = TRUE)
  if (whole) found <- c(found, cat)
  found <- sort(unique(found))
  listed <- length(found) >= 2 || length(ranges) > 0 || length(classes) > 0 || whole ||
    (code_line && length(found) > 0 && grepl("c\\(", text))
  list(codes = found, listed = listed)
}

check_case_codes_on_pages <- function() {
  header("Do the pages use the case definitions' codes?")
  if (!requireNamespace("yaml", quietly = TRUE)) {
    cat("The 'yaml' package is not installed, so this check is skipped.\n")
    return(invisible())
  }
  env <- new.env()
  sys.source(file.path(ROOT, "schema", "R", "load_schema.R"), envir = env)
  schema <- env$load_schema(file.path(ROOT, "schema"))

  n_lists <- 0L
  for (id in names(PAGE_CODE_DEFINITIONS)) {
    cat_ <- PAGE_CODE_DEFINITIONS[[id]]
    d <- env$get_definition(id, schema)
    codes <- env$definition_codes(id, schema)
    want <- sort(unique(codes$code[codes$use == "case" & startsWith(codes$code, cat_)]))
    yaml <- paste0("schema/definitions/", id, ".yaml")

    for (f in qmd_files()) {
      lines <- readLines(f, warn = FALSE, encoding = "UTF-8")
      # Code lines are read one at a time; prose is read a paragraph at a
      # time, because a list in the text can wrap over several lines.
      in_code <- FALSE
      unit <- integer()
      flush <- function(idx, code_line) {
        if (!length(idx)) return(invisible())
        got <- codes_in_text(paste(lines[idx], collapse = " "), cat_, code_line)
        if (!got$listed) return(invisible())
        n_lists <<- n_lists + 1L
        if (!identical(got$codes, want)) {
          at <- idx[grepl(cat_, lines[idx], fixed = TRUE)][1]
          fail(rel(f), ":", at, ": the ", id, " codes ", paste(got$codes, collapse = ", "),
               " differ from ", yaml, " (", paste(want, collapse = ", "), "). Type the ",
               "definition's codes on the page. If the definition is what is wrong, ",
               "correct the YAML, raise its version and run just build-schema-tables")
        }
      }
      for (i in seq_along(lines)) {
        if (grepl("^\\s*(```|~~~)", lines[i])) {
          flush(unit, FALSE)
          unit <- integer()
          in_code <- !in_code
          next
        }
        if (in_code) {
          flush(i, TRUE)
        } else if (!nzchar(trimws(lines[i]))) {
          flush(unit, FALSE)
          unit <- integer()
        } else {
          unit <- c(unit, i)
        }
        ver <- regmatches(lines[i], regexec(paste0('"', id, '"[^"]{0,15}version ([0-9]+)'),
                                            lines[i]))[[1]]
        if (length(ver) && as.integer(ver[2]) != d$version) {
          fail(rel(f), ":", i, ": names version ", ver[2], " of case definition \"", id,
               "\", but ", yaml, " is version ", d$version, ". Check the codes on the ",
               "page against the definition and update the version number")
        }
      }
      flush(unit, FALSE)
    }
  }
  cat("Compared ", n_lists, " code list(s) on the pages with ",
      length(PAGE_CODE_DEFINITIONS), " case definition(s).\n", sep = "")
}
