# Template 02: Differential Expression Volcano Plot with Non-Overlapping Gene Callouts

suppressPackageStartupMessages({
  library(ggplot2)
})

source("R/alcyone_theme.R")

set.seed(108)
n_genes <- 950
log2fc <- c(rnorm(860, 0, 0.55), rnorm(45, 2.0, 0.65), rnorm(45, -1.9, 0.65))
neglog10p <- pmax(0.05, abs(log2fc) * runif(n_genes, 1.1, 2.9) + rnorm(n_genes, 0.6, 0.7))
df <- data.frame(
  gene = sprintf("GENE%03d", seq_len(n_genes)),
  log2fc = log2fc,
  neglog10p = neglog10p
)
df$status <- ifelse(df$log2fc >= 1.0 & df$neglog10p >= 1.301, "Up-regulated",
             ifelse(df$log2fc <= -1.0 & df$neglog10p >= 1.301, "Down-regulated", "Not significant"))
df$status <- factor(df$status, levels = c("Up-regulated", "Down-regulated", "Not significant"))

# Pick 8 well-spaced top genes (4 up, 4 down) with staggered offsets so labels never collide
up_cand <- df[df$status == "Up-regulated", ]
up_cand <- up_cand[order(-up_cand$neglog10p), ]
up_top <- head(up_cand, 4)
up_top <- up_top[order(up_top$log2fc), ]
up_top$nudge_x <- c(-0.65, 0.45, -0.55, 0.45)
up_top$nudge_y <- c(0.45, -0.45, 0.70, 0.35)

dn_cand <- df[df$status == "Down-regulated", ]
dn_cand <- dn_cand[order(-dn_cand$neglog10p), ]
dn_top <- head(dn_cand, 4)
dn_top <- dn_top[order(dn_top$log2fc), ]
dn_top$nudge_x <- c(-0.30, -0.60, 0.55, 0.65)
dn_top$nudge_y <- c(0.55, -0.55, 0.65, -0.55)

labels_df <- rbind(dn_top, up_top)

pal <- c(
  "Up-regulated" = ALCYONE_PALETTE$rose_stroke,
  "Down-regulated" = ALCYONE_PALETTE$periwinkle_stroke,
  "Not significant" = ALCYONE_PALETTE$gray_fill
)

p <- ggplot(df, aes(x = log2fc, y = neglog10p, color = status)) +
  geom_vline(xintercept = c(-1, 1), linetype = "dashed", color = ALCYONE_PALETTE$reference, linewidth = 0.55) +
  geom_hline(yintercept = 1.301, linetype = "dashed", color = ALCYONE_PALETTE$reference, linewidth = 0.55) +
  geom_point(aes(alpha = status), size = 1.7) +
  scale_alpha_manual(values = c("Up-regulated" = 0.85, "Down-regulated" = 0.85, "Not significant" = 0.55), guide = "none") +
  geom_segment(
    data = labels_df,
    aes(x = log2fc, y = neglog10p, xend = log2fc + nudge_x * 0.85, yend = neglog10p + nudge_y * 0.82),
    color = ALCYONE_PALETTE$ink, linewidth = 0.35, inherit.aes = FALSE
  ) +
  geom_text(
    data = labels_df,
    aes(x = log2fc + nudge_x, y = neglog10p + nudge_y, label = gene),
    size = 3.0, fontface = "bold", color = ALCYONE_PALETTE$ink, inherit.aes = FALSE
  ) +
  scale_x_continuous(limits = c(-3.8, 4.2)) +
  scale_y_continuous(limits = c(0, 10.6)) +
  scale_color_manual(values = pal, name = NULL) +
  labs(x = expression(log[2]*"(Fold Change)"), y = expression(-log[10]*"(Adjusted P value)")) +
  theme_alcyone(10.5) +
  theme(legend.position = "top")

save_alcyone_plot(p, "examples/02_volcano_deg", width = 6.8, height = 5.0)
cat("Rendered 02_volcano_deg\n")
