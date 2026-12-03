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

# ---- The figures on figures.qmd and time-to-event.qmd -----------------------
# Each block repeats the code on its page, on a simulated analysis table with
# the columns the pages use. The theme replaces theme_minimal(), and the
# legend is kept where the figure has more than one group.
for (pkg in c("dplyr", "tidyr", "broom", "survival", "tidycmprsk", "ggsurvfit")) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    stop("Install ", pkg, " first: install.packages(\"", pkg, "\")")
  }
}
suppressPackageStartupMessages({
  library(dplyr); library(tidyr); library(survival); library(tidycmprsk); library(ggsurvfit)
})

# 150 exposed people, each with 4 comparison persons in a matched set. The
# outcome and death are competing events, and follow-up ends at the end of
# the data, which differs by person.
set.seed(20261203)
n_sets <- 150
df <- tibble(
  match_id = rep(seq_len(n_sets), each = 5),
  exposure = rep(c(1L, 0L, 0L, 0L, 0L), n_sets),
  pnr = seq_len(5 * n_sets),
  sex = factor(rbinom(5 * n_sets, 1, ifelse(exposure == 1, 0.55, 0.5)) , labels = c("Male", "Female")),
  age = round(rnorm(5 * n_sets, 12, 3), 1)
) %>%
  mutate(
    t_outcome = rexp(n(), ifelse(exposure == 1, 1 / 50, 1 / 100)),
    t_death = rexp(n(), 1 / 30),
    t_end = runif(n(), 2, 12),
    years_raw = pmin(t_outcome, t_death, t_end),
    status_code = case_when(t_outcome <= pmin(t_death, t_end) ~ 1L,
                            t_death <= pmin(t_outcome, t_end) ~ 2L, TRUE ~ 0L),
    outcome = as.integer(status_code == 1L),
    time_days = years_raw * 365.25
  )
# The model-based figures use the same table. Cells below 5 must not be drawn.
exposed_label <- function(x) factor(x, levels = c(1, 0), labels = c("Exposed", "Unexposed"))
guide_theme <- function(...) theme_registerguide() + theme(legend.position = "top", ...)

# Bar chart of counts (figures.qmd)
counts <- df %>%
  mutate(group = exposed_label(exposure)) %>%
  count(group, sex) %>%
  complete(group, sex, fill = list(n = 0))
stopifnot(all(counts$n >= 5))
p_bar <- ggplot(counts, aes(x = group, y = n, fill = sex)) +
  geom_col(position = "dodge") +
  scale_fill_registerguide(name = NULL) +
  labs(x = NULL, y = "Number of people") +
  guide_theme(panel.grid.major.x = element_blank())
save_guide_figure(p_bar, file.path(out_dir, "bar-example.svg"), height_in = 3.2)

# Bar chart with 95% confidence intervals (figures.qmd)
props <- df %>%
  mutate(group = exposed_label(exposure)) %>%
  group_by(group) %>%
  summarise(n = n(), x = sum(sex == "Female"), prop = x / n,
            se = sqrt(prop * (1 - prop) / n), .groups = "drop") %>%
  mutate(lower = prop - 1.96 * se, upper = prop + 1.96 * se)
stopifnot(all(props$x >= 5), all(props$n - props$x >= 5))
p_err <- ggplot(props, aes(x = group, y = prop)) +
  geom_col(fill = rg$teal, width = 0.6) +
  geom_errorbar(aes(ymin = lower, ymax = upper), width = 0.2, colour = rg$ink, linewidth = 0.7) +
  scale_y_continuous(labels = scales::percent) +
  labs(x = NULL, y = "Women, % (95% CI)") +
  theme_registerguide() + theme(panel.grid.major.x = element_blank())
save_guide_figure(p_err, file.path(out_dir, "errorbar-example.svg"), height_in = 3.2)

# Forest plot of the exposure in three models, log axis (figures.qmd)
models <- list(
  "Crude" = coxph(Surv(time_days, outcome) ~ exposure, data = df, cluster = pnr),
  "Adjusted for age and sex" = coxph(Surv(time_days, outcome) ~ exposure + age + sex,
                                     data = df, cluster = pnr),
  "Within matched sets" = coxph(Surv(time_days, outcome) ~ exposure + strata(match_id),
                               data = df, cluster = pnr)
)
est <- models %>%
  lapply(broom::tidy, conf.int = TRUE, exponentiate = TRUE) %>%
  bind_rows(.id = "model") %>%
  filter(term == "exposure") %>%
  mutate(model = factor(model, levels = rev(names(models))))
p_forest <- ggplot(est, aes(x = estimate, y = model)) +
  geom_vline(xintercept = 1, colour = rg$blue, linetype = "dashed", linewidth = 0.6) +
  geom_errorbar(aes(xmin = conf.low, xmax = conf.high), orientation = "y",
                width = 0, linewidth = 0.8, colour = rg$teal) +
  geom_point(size = 3, shape = 15, colour = rg$teal) +
  scale_x_log10() +
  labs(x = "Hazard ratio of the exposure (95% CI)", y = NULL) +
  theme_registerguide() +
  theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(colour = rg$ink))
save_guide_figure(p_forest, file.path(out_dir, "forest-example.svg"), height_in = 2.6)

# Cumulative incidence and Kaplan-Meier (time-to-event.qmd). Each curve stops
# at the last whole year with at least 5 people at risk in both groups.
MIN_AT_RISK <- 5
df <- df %>%
  mutate(years = time_days / 365.25,
         status = factor(status_code, levels = c(0, 1, 2), labels = c("censored", "outcome", "death")),
         group = exposed_label(exposure))
x_max <- df %>% group_by(group) %>%
  summarise(last = sort(years, decreasing = TRUE)[MIN_AT_RISK]) %>%
  pull(last) %>% min() %>% floor()
df_fig <- df %>%
  mutate(status = replace(status, years > x_max, "censored"),
         outcome = replace(outcome, years > x_max, 0L),
         years = pmin(years, x_max))
ticks <- pretty(c(0, x_max)); ticks <- ticks[ticks <= x_max]

curve_style <- list(
  scale_colour_manual(values = c(rg$teal, rg$grey), name = NULL),
  scale_fill_manual(values = c(rg$teal, rg$grey), name = NULL),
  scale_linetype_manual(values = c("solid", "22"), name = NULL),
  scale_x_continuous(breaks = ticks, expand = expansion(mult = c(0.07, 0.03))),
  scale_y_continuous(labels = scales::label_percent()),
  theme_registerguide(),
  theme(legend.position = "top")
)
risk_style <- add_risktable(risktable_stats = "n.risk", times = ticks,
                            stats_label = "Number at risk", size = 4.2,
                            theme = list(theme_risktable_default(axis.text.y.size = 12, plot.title.size = 12),
                                         ggplot2::scale_y_discrete(labels = c("Unexposed", "Exposed"))))

p_cif <- cuminc(Surv(years, status) ~ group, data = df_fig) %>%
  ggcuminc(outcome = "outcome", linewidth = 0.9) +
  add_confidence_interval() +
  risk_style +
  curve_style +
  labs(x = "Years since index date", y = "Cumulative incidence of the outcome")
save_guide_figure(p_cif, file.path(out_dir, "cif-example.svg"), height_in = 5.2)

p_km <- survfit2(Surv(years, outcome) ~ group, data = df_fig) %>%
  ggsurvfit(type = "risk", linewidth = 0.9) +
  add_confidence_interval() +
  risk_style +
  curve_style +
  labs(x = "Years since index date", y = "Cumulative risk of the outcome")
save_guide_figure(p_km, file.path(out_dir, "km-example.svg"), height_in = 5.2)

cat("Wrote the figures in", out_dir, "\n")
