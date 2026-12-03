# The guide's look for ggplot2 figures.
#
# tools/build-figures.R sources this file. To use the theme in your own script:
#   source("tools/theme_registerguide.R")
#   p + theme_registerguide()
#   save_guide_figure(p, "figures/name.svg")
#
# The colours are the tokens at the top of assets/custom.scss. Teal is the
# group or series the figure is about, grey is the comparison or context,
# amber marks something to take care with, blue is a marker such as a
# reference line. Teal, amber and blue have almost the same lightness, so
# colour is never the only difference: pair it with a line type, a shape or a
# direct label.

rg <- list(
  navy = "#00204d",
  ink = "#16212e",
  body = "#1e2935",
  muted = "#4f5d6b",
  grey = "#7b8794",
  rule = "#dde3ea",
  wash = "#f4f6f9",
  teal = "#0b6e5f",
  teal_bg = "#e6f2ef",
  amber = "#8a5a00",
  amber_bg = "#fbf3e2",
  blue = "#1558b0"
)

# Series order for discrete scales: the group the figure is about first.
rg_series <- c(rg$teal, rg$grey, rg$amber, rg$blue)

# No plot title, because the caption on the page is the title. No legend,
# because lines and groups are labelled directly in the figure.
theme_registerguide <- function(base_size = 12, base_family = "") {
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      text = ggplot2::element_text(colour = rg$body),
      plot.title = ggplot2::element_blank(),
      plot.subtitle = ggplot2::element_blank(),
      axis.title = ggplot2::element_text(colour = rg$muted, size = ggplot2::rel(1)),
      axis.text = ggplot2::element_text(colour = rg$muted, size = ggplot2::rel(1)),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(colour = rg$rule, linewidth = 0.4),
      axis.line.x = ggplot2::element_line(colour = rg$muted, linewidth = 0.4),
      legend.position = "none",
      strip.text = ggplot2::element_text(
        colour = rg$ink, face = "bold", hjust = 0, size = ggplot2::rel(1)
      ),
      plot.margin = ggplot2::margin(6, 10, 6, 6),
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
}

scale_colour_registerguide <- function(...) {
  ggplot2::scale_colour_manual(values = rg_series, ...)
}

scale_fill_registerguide <- function(...) {
  ggplot2::scale_fill_manual(values = rg_series, ...)
}

# Every example figure is 5 inches wide, drawn at 96 px per inch: the SVG is
# 480 units wide with width and height equal to the viewBox, like the
# hand-written figures. With base_size 12 the text is 16 px on a desktop and
# about 11 px on a 390 px phone, where the figure is drawn about 336 px wide.
save_guide_figure <- function(plot, file, height_in = 3.4, width_in = 5) {
  if (!grepl("\\.svg$", file)) stop("save_guide_figure() writes SVG: ", file)
  svglite::svglite(file, width = width_in * 96 / 72, height = height_in * 96 / 72, scaling = 96 / 72,
                   system_fonts = list(sans = "Helvetica"))
  print(plot)
  grDevices::dev.off()
  # svglite writes the size in pt. The lightbox needs plain pixel numbers.
  svg <- readLines(file, warn = FALSE)
  svg[2] <- gsub("(width|height)='([0-9.]+)pt'", "\\1='\\2'", svg[2])
  writeLines(svg, file)
  invisible(file)
}
