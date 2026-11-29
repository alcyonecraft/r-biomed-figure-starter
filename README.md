# Alcyone R / ggplot2 Biomedical Figure Starter (Free MIT Edition)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24644463.svg)](https://doi.org/10.5281/zenodo.24644463)

Restrained, print-calibrated `ggplot2` starter templates for clinical survival and bioinformatics differential expression—zero brittle wrapper dependencies (`ggplot2` + `survival` + `grid` only).

## Rendered Examples

| Kaplan-Meier + Aligned Risk Table | DEG Volcano (Non-Overlapping Callouts) |
| --- | --- |
| ![Kaplan-Meier Risk Table](examples/01_kaplan_meier_risktable.png) | ![DEG Volcano](examples/02_volcano_deg.png) |

## Included in This Free Starter

- `R/alcyone_theme.R` — Soft-Academic Dual-Tone palette, sans-serif >= 7 pt print calibration, and 400 dpi PNG + vector PDF exporter.
- `01_kaplan_meier_risktable.R` — Kaplan-Meier curve with 95% CI ribbon, log-rank P value, and aligned `Number at risk` table.
- `02_volcano_deg.R` — Differential expression volcano plot with non-overlapping top gene callouts.

## Quickstart

```bash
Rscript 01_kaplan_meier_risktable.R
Rscript 02_volcano_deg.R
```

## Full 6-Template Biomedical Suite (Launch Offer ~50% Off)

Need the pathway enrichment dotplot, multivariable clinical regression forest plot, multi-group violin + boxplot + jitter with Wilcoxon brackets, and clustered correlation heatmap?

- **Alcyone R / ggplot2 Biomedical Figure Kit**: https://alcyonecraft.gumroad.com/l/r-biomed-figure-kit?utm_source=github&utm_medium=readme&utm_campaign=a4_starter
- **Alcyone Complete Researcher Suite (7-in-1 Bundle · $69)**: https://alcyonecraft.gumroad.com/l/complete-researcher-suite?utm_source=github&utm_medium=readme&utm_campaign=a4_bundle
- **All Alcyone Research Suites**: https://alcyonecraft.gumroad.com/?utm_source=github&utm_medium=readme&utm_campaign=a4_storefront
- **Free Browser Utilities (De-AI Linter & 7 pt Font Calibrator)**: https://alcyonecraft.github.io/tools.html?utm_source=github&utm_medium=readme&utm_campaign=a4_tools
- Use code **`GITHUB20`** at checkout for an extra **20% off** (`LAUNCH20` also active).
