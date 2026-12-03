# schema-pages.R - one page per register, written from the schema.
#
# Sourced by build-schema-tables.R, which defines md_table, register_body,
# overlap_years and grain_text. Pages go to registers/<id>.qmd, where Quarto
# renders them at registerguide.org/registers/<id>.html. They are committed,
# like _generated/, so a change to a fact shows up as a diff. A register's
# hand-written notes sit in registers/_notes/<id>.md and are included, never
# generated.

# A register gets a page when it has a description and at least this many
# columns. Below that the page would hold a name, a key and not much else.
PAGE_MIN_COLUMNS <- 5

REPO_ROOT <- normalizePath(file.path(schema_root(), ".."), mustWork = FALSE)

# Hand-written notes, one file per register, included on its page. The folder
# starts with an underscore, so Quarto does not render the files as pages.
NOTES_DIR <- file.path(REPO_ROOT, "registers", "_notes")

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

# Wrap every table in the .ref-table div, so the register pages share the look
# of the hand-written look-up tables: names that do not break mid-word, a table
# that scrolls inside itself on a phone. The cells of a join table, and the
# years column of a column table, stay on one line. Below 576 px a column or
# join table is drawn as one card per row (assets/tables.scss): rg-cols puts
# the label under the column name, rg-joins puts the key, cardinality and
# years on one line under the register.
wrap_tables <- function(lines) {
  out <- character()
  i <- 1
  while (i <= length(lines)) {
    if (!startsWith(lines[i], "| ")) {
      out <- c(out, lines[i])
      i <- i + 1
      next
    }
    j <- i
    while (j < length(lines) && startsWith(lines[j + 1], "| ")) j <- j + 1
    join_table <- grepl("^\\| (Joins to|Documented on) ", lines[i])
    column_table <- grepl("^\\| Column \\| Label \\| Type \\| Role ", lines[i])
    years_last <- !join_table && grepl("Years \\|$", lines[i])
    out <- c(out,
             if (length(out) && nzchar(out[length(out)])) "",
             paste0("::: {.ref-table .nowrap-first-col",
                    if (join_table) " .nowrap-cells .rg-cards .rg-joins" else "",
                    if (column_table) " .rg-cards .rg-cols" else "",
                    if (years_last) " .nowrap-last-col" else "", "}"),
             "", lines[i:j], "", ":::")
    i <- j + 1
    if (i <= length(lines) && nzchar(lines[i])) out <- c(out, "")
  }
  out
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

# The register's name as a subtitle. The schema keeps DST's wording, which
# often starts with the register code ("FTBARN - Fertilitet: børn") and joins
# parts with " - ". The title already shows the code, so it is left out here,
# and the joins are written as a colon.
display_name <- function(name, id) {
  name <- sub(paste0("^", toupper(id), " - "), "", name, ignore.case = TRUE)
  gsub(" - ", ": ", name, fixed = TRUE)
}

register_page <- function(id, schema, pages) {
  reg <- get_register(id, schema)
  up <- "../"

  # Front matter. The title is the register id, which is what people search for.
  desc <- gsub("\"", "'", first_sentence(reg$description))
  notes_file <- file.path(NOTES_DIR, paste0(id, ".md"))
  has_notes <- file.exists(notes_file)
  out <- c(
    "---",
    paste0("title: \"", toupper(id), "\""),
    paste0("subtitle: \"", gsub("\"", "'", display_name(reg$name, id)), "\""),
    paste0("pagetitle: \"", toupper(id), " register: columns, joins and years covered\""),
    paste0("description: \"", desc, "\""),
    # The eyebrow above the title names this page's place in the sidebar
    # (tools/page-anatomy.lua); register pages are not listed there themselves.
    "sidebar-parent: register-reference.qmd",
    "---",
    "",
    paste0("<!-- Generated from schema/registers/", id,
           ".yaml by tools/build-schema-tables.R. Do not edit by hand.",
           if (has_notes) paste0(" The notes are written by hand in registers/_notes/", id, ".md.") else "",
           " -->"),
    "",
    # Shown in the line under the title (tools/page-anatomy.lua).
    "::: {.page-status kind=\"schema\"}",
    paste0(if (has_notes) "The tables on this page are generated from the schema. They describe the register as "
           else "This page is generated from the schema and describes the register as ",
           "documented, not your delivery."),
    ":::",
    "",
    gsub("\\s+", " ", reg$description),
    ""
  )

  # Key facts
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
  # A definition list in a .facts div, drawn as a grid of labelled cells
  # (tools/components.lua).
  out <- c(out, "::: {.facts}", "",
           unlist(lapply(rows, function(r) c(r[1], paste0(":   ", r[2]), ""))),
           ":::", "",
           paste0("[Search the columns of ", toupper(id), "](", up, "find-a-variable.html?register=", id,
                  ") or see [how the registers join](", up, "registers-join.qmd)."),
           "")
  if (isTRUE(reg$deprecated)) {
    out <- c(out, paste0("::: {.callout-warning}\nThis register is closed",
      if (length(reg$superseded_by)) paste0(" and replaced by ",
        paste(vapply(unlist(reg$superseded_by), register_ref, "", pages = pages), collapse = ", ")) else "",
      ". Check that it still covers your period.\n:::"), "")
  }
  if (!is.null(reg$overlap_note)) {
    out <- c(out, paste0("::: {.callout-note}\n", gsub("\\s+", " ", reg$overlap_note), "\n:::"), "")
  }

  # Notes written by hand: pitfalls and examples that are not in the schema.
  if (has_notes) {
    out <- c(out, "## Notes", "", paste0("{{< include _notes/", id, ".md >}}"), "")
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
    "coverage ranges. See [How the registers join](", up, "registers-join.qmd) for the picture."), "")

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
  # The overview page only links here, and the page itself is not a use of the
  # register.
  files <- setdiff(files, c("register-reference.qmd", paste0("registers/", id, ".qmd")))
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
           "",
           paste0("Something wrong or missing? [Report a fact about ", toupper(id),
                  "](https://github.com/register-guide/registers-guide/issues/new?template=register-fact.yml&register=",
                  id, ") with a source."))
  while (length(out) && !nzchar(out[length(out)])) out <- out[-length(out)]
  wrap_tables(out)
}

build_register_pages <- function(schema = load_schema()) {
  pages <- register_page_ids(schema)
  dir.create(PAGES_OUT, showWarnings = FALSE, recursive = TRUE)
  for (id in pages) writeLines(register_page(id, schema, pages), file.path(PAGES_OUT, paste0(id, ".qmd")))
  cat("wrote", length(pages), "register pages to", normalizePath(PAGES_OUT, mustWork = FALSE), "\n")
}

# The join picture and the pick-a-register table --------------------------------
#
# Both are built from `relationships` only, so they show what has been written
# down. A join that nobody has documented is absent, and the page says so.

# Every documented join once per register pair, whichever side wrote it.
join_pairs <- function(schema) {
  rows <- lapply(sort(names(schema$registers)), function(id) {
    lapply(get_register(id, schema)$relationships, function(x)
      data.frame(a = min(id, x$to), b = max(id, x$to), stringsAsFactors = FALSE))
  })
  unique(do.call(rbind, unlist(rows, recursive = FALSE)))
}

# The registers drawn: those on the overview page (not hidden satellites),
# ranked by how many other registers they have a documented join with, ties by
# how many of their columns the schema marks as used in the guide, then by id.
JOIN_GRAPH_SIZE <- 15

graph_registers <- function(schema, pairs = join_pairs(schema)) {
  ids <- Filter(function(id) !isTRUE(get_register(id, schema)$hide_from_overview),
                sort(names(schema$registers)))
  deg <- vapply(ids, function(id) sum(pairs$a == id | pairs$b == id), numeric(1))
  used <- vapply(ids, function(id)
    sum(vapply(get_register(id, schema)$columns, function(x) isTRUE(x$key), logical(1))), numeric(1))
  ids[order(-deg, -used, ids)][seq_len(min(JOIN_GRAPH_SIZE, length(ids)))]
}

# Put registers that join each other next to each other on the ring.
ring_order <- function(nodes, pairs, centre) {
  rest <- setdiff(nodes, centre)
  adj <- function(id) {
    o <- c(pairs$b[pairs$a == id], pairs$a[pairs$b == id])
    intersect(o, rest)
  }
  seen <- character()
  walk <- function(id) {
    if (id %in% seen) return()
    seen <<- c(seen, id)
    for (n in sort(adj(id))) walk(n)
  }
  comp_size <- vapply(rest, function(id) length(adj(id)), numeric(1))
  for (id in rest[order(-comp_size, rest)]) walk(id)
  seen
}

svg_text <- function(x) gsub(">", "&gt;", gsub("<", "&lt;", gsub("&", "&amp;", x)))

join_graph_svg <- function(schema, pairs, nodes, pages) {
  centre <- "bef"
  in_pic <- pairs[pairs$a %in% nodes & pairs$b %in% nodes, , drop = FALSE]
  linked <- unique(c(in_pic$a, in_pic$b))
  # BEF in the middle, the registers it joins to on a ring, and the registers
  # with no documented join to any other register in the picture in a row
  # underneath, so a missing line is visible as a separate group.
  alone <- setdiff(nodes, linked)
  ring <- ring_order(setdiff(nodes, alone), in_pic, centre)
  n <- length(ring)
  W <- 800; fs <- 25; rx <- 290; ry <- 245
  strip_h <- if (length(alone)) 110 else 0
  H <- 2 * ry + 130 + strip_h
  cx <- W / 2; cy <- ry + 65
  pos <- list(); pos[[centre]] <- c(cx, cy)
  for (i in seq_along(ring)) {
    ang <- -pi / 2 + pi / n + (i - 1) * 2 * pi / n
    pos[[ring[i]]] <- c(cx + rx * cos(ang), cy + ry * sin(ang))
  }
  for (i in seq_along(alone)) {
    pos[[alone[i]]] <- c(W * (i - 0.5) / length(alone), 2 * ry + 130 + 45)
  }
  # A name longer than 14 characters breaks after an underscore.
  lines_of <- function(id) {
    if (nchar(id) <= 14) return(id)
    us <- gregexpr("_", id)[[1]]
    cut <- us[which.min(abs(us - nchar(id) / 2))]
    c(substr(id, 1, cut), substr(id, cut + 1, nchar(id)))
  }
  box_w <- function(id) max(nchar(lines_of(id))) * 14 + 24
  box_h <- function(id) if (length(lines_of(id)) == 1) 44 else 70

  svg <- c(
    paste0("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 ", W, " ", H,
           "\" class=\"join-graph\" role=\"group\" aria-labelledby=\"jg-title jg-desc\" ",
           "font-family=\"-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif\" font-size=\"", fs, "\">"),
    "<title id=\"jg-title\">Documented joins between the most connected registers</title>",
    paste0("<desc id=\"jg-desc\">BEF is in the centre. ", n, " registers around it have a ",
           "documented join to another register in this picture, shown as lines. ",
           if (length(alone)) paste0(length(alone), " registers in a row below have a documented join only to registers outside this picture, or none in the schema yet: ",
                                     paste(toupper(alone), collapse = ", "), ". ") else "",
           "The table below the picture lists every documented join with its key, ",
           "cardinality and years.</desc>")
  )
  for (i in seq_len(nrow(in_pic))) {
    p <- pos[[in_pic$a[i]]]; q <- pos[[in_pic$b[i]]]
    hub <- centre %in% c(in_pic$a[i], in_pic$b[i])
    svg <- c(svg, sprintf(
      "<line x1=\"%.1f\" y1=\"%.1f\" x2=\"%.1f\" y2=\"%.1f\" style=\"stroke:%s;stroke-width:1.5\"/>",
      p[1], p[2], q[1], q[2], if (hub) "var(--teal,#0b6e5f)" else "var(--mut,#4a5a6a)"))
  }
  if (length(alone)) {
    svg <- c(svg, sprintf(
      "<text x=\"%d\" y=\"%d\" text-anchor=\"middle\" font-size=\"%d\" style=\"fill:var(--mut,#4a5a6a)\">Joins only to registers not drawn here</text>",
      W / 2, 2 * ry + 130 + 4, fs - 1))
  }
  for (id in c(centre, ring, alone)) {
    p <- pos[[id]]; w <- box_w(id); h <- box_h(id); ls <- lines_of(id)
    dash <- if (id %in% linked) "" else " stroke-dasharray=\"6 4\""
    sw <- if (id == centre) 2 else 1
    g <- c(sprintf("<rect x=\"%.1f\" y=\"%.1f\" width=\"%.1f\" height=\"%.1f\" rx=\"8\" style=\"fill:%s;stroke:%s;stroke-width:%s\"%s/>",
                   p[1] - w / 2, p[2] - h / 2, w, h,
                   if (id == centre) "var(--teal-bg,#e3f3ef)" else "var(--bg-soft,#f8fafc)",
                   if (id == centre) "var(--teal,#0b6e5f)" else "var(--mut,#4a5a6a)", sw, dash))
    for (j in seq_along(ls)) {
      y <- p[2] + (j - (length(ls) + 1) / 2) * (fs + 2) + fs * 0.35
      g <- c(g, sprintf("<text x=\"%.1f\" y=\"%.1f\" text-anchor=\"middle\" style=\"fill:var(--ink,#1d2b3a);text-decoration:none\"%s>%s</text>",
                        p[1], y, if (id == centre) " font-weight=\"700\"" else "", svg_text(ls[j])))
    }
    if (id %in% pages) {
      g <- c(sprintf("<a href=\"registers/%s.html\" style=\"text-decoration:none\"><title>%s: open the register page</title>", id, toupper(id)), g, "</a>")
    }
    svg <- c(svg, g)
  }
  c(svg, "</svg>")
}

build_join_pages <- function(schema = load_schema()) {
  pages <- register_page_ids(schema)
  pairs <- join_pairs(schema)
  nodes <- graph_registers(schema, pairs)
  n_regs <- length(schema$registers)
  n_bef <- sum(pairs$a == "bef" | pairs$b == "bef")

  graph <- c(
    paste0("<!-- Generated from schema/registers/ by tools/build-schema-tables.R. Do not edit by hand. -->"),
    "",
    paste0("The schema documents ", nrow(pairs), " joins between ", n_regs, " registers, counting a join ",
           "written on both sides once. ", n_bef, " of them involve BEF. The picture shows the ",
           length(nodes), " registers on the overview page with the most documented joins, ",
           "ties broken by how many of their columns the guide marks as used."),
    "",
    "```{=html}",
    "<figure class=\"join-figure\">",
    join_graph_svg(schema, pairs, nodes, pages),
    "<figcaption>Documented joins. A line is a join the schema records. Registers in the dashed row have a documented join only to registers outside the picture, or none in the schema yet. The picture does not show LPR_ADM and LPR_DIAG joined on recnum, for example, because LPR_DIAG is not drawn. A missing line does not mean the join is impossible.</figcaption>",
    "</figure>",
    "```"
  )
  writeLines(graph, file.path(OUT, "registers-join-graph.md"))

  # One row per documented join, as written on the register that holds the key.
  ids <- sort(names(schema$registers))
  link <- function(id) if (id %in% pages) sprintf("<a href=\"registers/%s.html\">%s</a>", id, toupper(id)) else
    sprintf("<code>%s</code>", id)
  rows <- list()
  for (id in ids) {
    reg <- get_register(id, schema)
    for (x in reg$relationships) {
      target <- schema$registers[[x$to]]
      yrs <- if (is.null(target)) NA_character_ else overlap_years(reg, get_register(x$to, schema))
      k <- if (!is.null(x$to_key) && tolower(x$to_key) != tolower(x$key)) paste0(x$key, " = ", x$to_key) else x$key
      rows[[length(rows) + 1]] <- sprintf(
        "<tr data-regs=\"%s %s\"><td>%s</td><td>%s</td><td><code>%s</code></td><td>%s</td><td>%s</td></tr>",
        id, x$to, link(id), link(x$to), svg_text(k), gsub("_", "-", x$cardinality %||% "not documented"),
        if (is.na(yrs)) "not documented" else yrs)
    }
  }
  inv <- sort(unique(unlist(strsplit(sub("^<tr data-regs=\"([^\"]*)\".*$", "\\1", unlist(rows)), " "))))
  table <- c(
    "<!-- Generated from schema/registers/ by tools/build-schema-tables.R. Do not edit by hand. -->",
    "",
    "```{=html}",
    "<div id=\"join-pick\">",
    "<p><label for=\"jp-reg\">Pick a register: </label>",
    "<select id=\"jp-reg\"><option value=\"\">All registers</option>",
    paste0("<option value=\"", inv, "\">", toupper(inv), "</option>"),
    "</select> <span id=\"jp-count\" role=\"status\"></span></p>",
    "<div class=\"ref-table nowrap-cells\">",
    "<table class=\"table table-sm\" id=\"jp-table\">",
    "<thead><tr><th>Written on</th><th>Joins to</th><th>Key</th><th>Cardinality</th><th>Years both cover</th></tr></thead>",
    "<tbody>", unlist(rows), "</tbody></table></div></div>",
    "<script>",
    "(function () {",
    "  var sel = document.getElementById('jp-reg'), n = document.getElementById('jp-count');",
    "  var rows = document.querySelectorAll('#jp-table tbody tr');",
    "  function apply() {",
    "    var v = sel.value, shown = 0;",
    "    rows.forEach(function (r) {",
    "      var ok = !v || (' ' + r.getAttribute('data-regs') + ' ').indexOf(' ' + v + ' ') !== -1;",
    "      r.hidden = !ok; if (ok) shown++;",
    "    });",
    "    n.textContent = shown + ' documented join' + (shown === 1 ? '' : 's');",
    "  }",
    "  sel.addEventListener('change', apply); apply();",
    "})();",
    "</script>",
    "```"
  )
  writeLines(table, file.path(OUT, "registers-join-table.md"))
  cat("wrote the join picture of", length(nodes), "registers and a table of",
      length(rows), "documented joins\n")
}
