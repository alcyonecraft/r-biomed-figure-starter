# Alcyone Soft-Academic Dual-Tone R / ggplot2 Theme & Print Export Helpers

ALCYONE_PALETTE <- list(
  mint_fill = "#77D6C7",
  mint_tint = "#C4ECDA",
  mint_stroke = "#2F868D",
  periwinkle_fill = "#809ED7",
  periwinkle_tint = "#DAE2F5",
  periwinkle_stroke = "#4B6EB0",
  rose_fill = "#E57C84",
  rose_tint = "#F5B7BE",
  rose_stroke = "#C24B56",
  lavender_fill = "#B1AFD4",
  lavender_tint = "#E9E3EB",
  lavender_stroke = "#77609B",
  apricot_fill = "#F4B183",
  apricot_tint = "#F8CDAC",
  apricot_stroke = "#D47A38",
  sage_fill = "#B3D5AA",
  sage_tint = "#E1EFD9",
  sage_stroke = "#548B50",
  gray_fill = "#D5D6DC",
  gray_tint = "#EFEFF2",
  gray_stroke = "#6C6F78",
  reference = "#C8C8CE",
  ink = "#3A3A3A"
)

ALCYONE_FILLS <- c(
  ALCYONE_PALETTE$mint_fill,
  ALCYONE_PALETTE$periwinkle_fill,
  ALCYONE_PALETTE$apricot_fill,
  ALCYONE_PALETTE$lavender_fill,
  ALCYONE_PALETTE$rose_fill,
  ALCYONE_PALETTE$sage_fill
)

ALCYONE_STROKES <- c(
  ALCYONE_PALETTE$mint_stroke,
  ALCYONE_PALETTE$periwinkle_stroke,
  ALCYONE_PALETTE$apricot_stroke,
  ALCYONE_PALETTE$lavender_stroke,
  ALCYONE_PALETTE$rose_stroke,
  ALCYONE_PALETTE$sage_stroke
)

theme_alcyone <- function(base_size = 10.5) {
  ink <- ALCYONE_PALETTE$ink
  ggplot2::theme_classic(base_size = base_size, base_family = "sans") +
    ggplot2::theme(
      text = ggplot2::element_text(color = ink),
      axis.text = ggplot2::element_text(color = ink, size = base_size - 0.5),
      axis.title = ggplot2::element_text(color = ink, size = base_size + 0.5),
      axis.line = ggplot2::element_line(color = ink, linewidth = 0.45),
      axis.ticks = ggplot2::element_line(color = ink, linewidth = 0.45),
      legend.background = ggplot2::element_blank(),
      legend.key = ggplot2::element_blank(),
      legend.text = ggplot2::element_text(color = ink, size = base_size - 1.0),
      legend.title = ggplot2::element_text(color = ink, size = base_size - 0.5, face = "bold"),
      panel.background = ggplot2::element_rect(fill = "white", color = NA),
      plot.background = ggplot2::element_rect(fill = "white", color = NA),
      strip.background = ggplot2::element_blank(),
      strip.text = ggplot2::element_text(color = ink, face = "bold", size = base_size)
    )
}

save_alcyone_plot <- function(plot_obj, out_stem, width = 7.2, height = 4.8, dpi = 400) {
  dir.create(dirname(out_stem), recursive = TRUE, showWarnings = FALSE)
  png_path <- paste0(out_stem, ".png")
  pdf_path <- paste0(out_stem, ".pdf")
  ggplot2::ggsave(png_path, plot = plot_obj, width = width, height = height, dpi = dpi, bg = "white")
  ggplot2::ggsave(pdf_path, plot = plot_obj, width = width, height = height, bg = "white")
  c(png_path, pdf_path)
}
