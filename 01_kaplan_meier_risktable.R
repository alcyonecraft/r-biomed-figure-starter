# Template 01: Kaplan-Meier Survival Curve + 95% CI + Number at Risk Table (Zero Extra Packages)

suppressPackageStartupMessages({
  library(ggplot2)
  library(survival)
  library(grid)
})

source("R/alcyone_theme.R")

set.seed(42)
n <- 240
group <- factor(rep(c("High Signature", "Low Signature"), each = n / 2),
                levels = c("Low Signature", "High Signature"))
rate <- ifelse(group == "High Signature", 0.032, 0.014)
time_m <- pmin(rexp(n, rate = rate), 60)
censor_t <- runif(n, 24, 64)
obs_time <- pmin(time_m, censor_t)
status <- as.integer(time_m <= censor_t)
df <- data.frame(time = obs_time, status = status, group = group)

fit <- survfit(Surv(time, status) ~ group, data = df)
lr <- survdiff(Surv(time, status) ~ group, data = df)
pval <- 1 - pchisq(lr$chisq, df = length(lr$n) - 1)
p_label <- ifelse(pval < 0.001, "Log-rank P < 0.001", sprintf("Log-rank P = %.3f", pval))

s <- summary(fit, times = seq(0, 60, by = 0.5), extend = TRUE)
km_df <- data.frame(
  time = s$time,
  surv = s$surv,
  lower = s$lower,
  upper = s$upper,
  strata = factor(gsub("^group=", "", s$strata), levels = c("Low Signature", "High Signature"))
)

risk_times <- c(0, 12, 24, 36, 48, 60)
rs <- summary(fit, times = risk_times, extend = TRUE)
risk_df <- data.frame(
  time = rs$time,
  n.risk = rs$n.risk,
  strata = factor(gsub("^group=", "", rs$strata), levels = c("Low Signature", "High Signature"))
)

cols_stroke <- c("Low Signature" = ALCYONE_PALETTE$mint_stroke, "High Signature" = ALCYONE_PALETTE$rose_stroke)
cols_tint <- c("Low Signature" = ALCYONE_PALETTE$mint_tint, "High Signature" = ALCYONE_PALETTE$rose_tint)

p_km <- ggplot(km_df, aes(x = time, y = surv, color = strata, fill = strata)) +
  geom_ribbon(aes(ymin = lower, ymax = upper), alpha = 0.38, color = NA) +
  geom_step(linewidth = 0.95) +
  scale_color_manual(values = cols_stroke, name = NULL) +
  scale_fill_manual(values = cols_tint, name = NULL) +
  scale_x_continuous(breaks = risk_times, limits = c(0, 62), expand = c(0.02, 0)) +
  scale_y_continuous(limits = c(0, 1.02), breaks = seq(0, 1, 0.2), expand = c(0, 0.02)) +
  labs(x = "Follow-up Time (Months)", y = "Overall Survival Probability") +
  annotate("text", x = 3, y = 0.14, label = p_label, hjust = 0, size = 3.6, fontface = "bold", color = ALCYONE_PALETTE$ink) +
  theme_alcyone(10.5) +
  theme(legend.position = c(0.80, 0.88), plot.margin = margin(8, 14, 4, 10))

p_risk <- ggplot(risk_df, aes(x = time, y = strata, label = n.risk, color = strata)) +
  geom_text(size = 3.3, fontface = "bold", show.legend = FALSE) +
  scale_color_manual(values = cols_stroke) +
  scale_x_continuous(breaks = risk_times, limits = c(0, 62), expand = c(0.02, 0)) +
  labs(x = NULL, y = NULL, title = "Number at risk") +
  theme_alcyone(10.0) +
  theme(
    plot.title = element_text(size = 9.5, face = "bold", hjust = 0, margin = margin(b = 2)),
    axis.line = element_blank(),
    axis.ticks = element_blank(),
    axis.text.x = element_blank(),
    axis.text.y = element_text(size = 9.2, face = "bold", color = ALCYONE_PALETTE$ink),
    plot.margin = margin(2, 14, 8, 10)
  )

render_combined <- function(file_path, device_fn) {
  device_fn(file_path)
  grid.newpage()
  pushViewport(viewport(layout = grid.layout(2, 1, heights = unit(c(3.7, 1.15), "null"))))
  print(p_km, vp = viewport(layout.pos.row = 1, layout.pos.col = 1))
  print(p_risk, vp = viewport(layout.pos.row = 2, layout.pos.col = 1))
  dev.off()
}

dir.create("examples", showWarnings = FALSE)
render_combined("examples/01_kaplan_meier_risktable.png", function(f) png(f, width = 7.4, height = 5.1, units = "in", res = 400, bg = "white"))
render_combined("examples/01_kaplan_meier_risktable.pdf", function(f) pdf(f, width = 7.4, height = 5.1, bg = "white"))
cat("Rendered 01_kaplan_meier_risktable\n")
