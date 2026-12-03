#!/usr/bin/env Rscript

# build-figures.R - write the guide's ggplot example figures as SVG files in
# figures/
#
# The site never runs R when it is rendered. Run this by hand when the theme or
# one of the figures changes, then commit the SVG files:
#
#   just build-figures
#
# Needs ggplot2 and svglite. Every figure is made from simulated data with a
# fixed seed, so a rerun gives the same file. The theme is in
# tools/theme_registerguide.R. Put a new figure in its own block below, call
# save_guide_figure(), and add the file to the page with a caption, fig-alt
# and a #fig- id.

ROOT <- normalizePath(file.path(
  dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."
))
if (is.na(ROOT) || !dir.exists(ROOT)) ROOT <- getwd()
for (pkg in c("ggplot2", "svglite")) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    stop("Install ", pkg, " first: install.packages(\"", pkg, "\")")
  }
}
library(ggplot2)
source(file.path(ROOT, "tools", "theme_registerguide.R"))

out_dir <- file.path(ROOT, "figures")
text_size <- 12 / .pt # 12 pt in geom_text()

# A normal and a right-skewed variable. The skewed one is bounded at 150 and
# has a tail of extreme values, which pulls its mean above its median.
set.seed(20261203)
n <- 2000
normal <- rnorm(n, mean = 170, sd = 8)
skewed <- 150 + c(rgamma(0.9 * n, shape = 1.5, scale = 9), runif(0.1 * n, 60, 170))

dist <- data.frame(
  value = c(normal, skewed),
  shape = factor(rep(c("Normal", "Skewed"), each = n), levels = c("Normal", "Skewed"))
)

p_dist <- ggplot(dist, aes(value)) +
  geom_density(
    data = ~ subset(.x, shape == "Normal"),
    fill = rg$teal, colour = rg$teal, alpha = 0.25, linewidth = 0.8, n = 128
  ) +
  geom_density(
    data = ~ subset(.x, shape == "Skewed"),
    fill = rg$teal, colour = rg$teal, alpha = 0.25, linewidth = 0.8, n = 128,
    bounds = c(150, Inf)
  ) +
  facet_wrap(vars(shape), scales = "free") +
  scale_x_continuous(breaks = scales::breaks_pretty(n = 3)) +
  scale_y_continuous(breaks = NULL) +
  labs(x = "Value", y = "Density") +
  theme_registerguide() +
  theme(panel.spacing.x = grid::unit(1.2, "lines"))

save_guide_figure(p_dist, file.path(out_dir, "distribution-normal-vs-skewed.svg"), height_in = 2.6)

# The skewed variable with its mean and median. The mean is amber and dashed,
# the median teal and solid, and each is labelled on the line.
mean_x <- mean(skewed)
median_x <- median(skewed)
dens <- density(skewed, from = 150, to = max(skewed), bw = "nrd0")
top <- max(dens$y)

p_mean <- ggplot(data.frame(value = skewed), aes(value)) +
  geom_density(fill = rg$teal, colour = rg$teal, alpha = 0.18, linewidth = 0.8, n = 128,
               bounds = c(150, Inf)) +
  geom_vline(xintercept = median_x, colour = rg$teal, linewidth = 0.9) +
  geom_vline(xintercept = mean_x, colour = rg$amber, linewidth = 0.9, linetype = "22") +
  annotate("text", x = median_x - 1.5, y = top * 1.12, label = "median", hjust = 1,
           colour = rg$teal, fontface = "bold", size = text_size) +
  annotate("text", x = mean_x + 1.5, y = top * 1.12, label = "mean", hjust = 0,
           colour = rg$amber, fontface = "bold", size = text_size) +
  scale_x_continuous(breaks = scales::breaks_pretty(n = 5), limits = c(135, NA)) +
  scale_y_continuous(breaks = NULL, expand = expansion(mult = c(0, 0.2))) +
  labs(x = "Value", y = "Density") +
  theme_registerguide()

save_guide_figure(p_mean, file.path(out_dir, "mean-vs-median.svg"), height_in = 2.6)

# Phase 2, after the code on the pages is final: the forest plot
# (figures.qmd), the Kaplan-Meier figure (time-to-event.qmd) and the bar and
# error-bar charts (figures.qmd) are made here from the code each page shows.

cat("Wrote the figures in", out_dir, "\n")
