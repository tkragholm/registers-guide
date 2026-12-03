# Figures

Rules for the SVG files in this folder. Start a hand-written figure from
`_template.svg`.

## Hand-written figures

- The `viewBox` is 480 wide, and `width` and `height` are the same numbers as
  the `viewBox`. The figure is then 480 px wide on a desktop and about 336 px
  on a phone, and it opens at its own size when a reader taps it.
- All text is 16 px, one size. Weight and colour carry the hierarchy. On a
  phone 16 px becomes about 11 px, the smallest size that stays readable. Put
  labels above their line or next to a marker, and keep them short.
- The first element is a white rectangle the size of the `viewBox`, so the
  figure stays readable on the dark background of the lightbox.
- Colour means one thing. Teal is the group, time or format the figure is
  about. Amber is an event, censoring or something to take care with. Blue is
  a marker such as the index date or the outcome. Grey is context. Colour is
  never the only difference: add a shape, a dash or a word.
- Each colour is written as `var(--teal, #0b6e5f)`. The fallback is used when
  the SVG is loaded as an image, which cannot read the page's CSS.
- Text is real text, in the system font stack. Do not turn it into paths.
  Text must have at least 4.5:1 contrast with its background.
- Every file has a `<title>` and a `<desc>` that say what the figure shows.

## Charts made in R

`tools/build-figures.R` makes each chart from simulated data with a fixed seed,
using `theme_registerguide()` from `tools/theme_registerguide.R`. It needs
ggplot2 and svglite. `save_guide_figure()` writes the file 480 px wide with
16 px text, so charts follow the same size rule. The code on the page and the
code in the script must give the same figure.

## Not yet remade

The forest plot, the Kaplan-Meier figure and the bar charts on `figures.qmd`
are still PNG files in `images/`. They are remade here once the code on their
pages is final.
