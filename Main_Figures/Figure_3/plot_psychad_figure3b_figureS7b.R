#!/usr/bin/env Rscript
# Two matched PsychAD forest figures: eGene-or-eProgram CoS union (Figure 3b)
# and the same two methods plus colocalized eProgram CoS (Figure S7b).
# Input tables contain point
# estimates and 21-chromosome LOCO 95% intervals.
suppressPackageStartupMessages({
  library(ggplot2)
  library(cowplot)
})
# grid uses the PostScript font database for off-device text metrics. Register
# Arial metrics there; SVG, PDF, PNG and TIFF still use the actual Arial font.
if (!"Arial" %in% names(grDevices::postscriptFonts())) {
  grDevices::postscriptFonts(
    Arial = grDevices::postscriptFonts()[["Helvetica"]]
  )
}
if (!"Arial" %in% names(grDevices::pdfFonts())) {
  grDevices::pdfFonts(Arial = grDevices::pdfFonts()[["Helvetica"]])
}

arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
stopifnot(length(arg) == 1L)
here <- dirname(normalizePath(sub("^--file=", "", arg)))
contexts <- c("Ast", "Exc", "Inh", "Mic", "Oli", "OPC")
context_labels <- c(Ast = "Ast", Exc = "Exc", Inh = "Inh",
                    Mic = "Mic (Immune)", Oli = "Oli", OPC = "OPC")
fm_colour <- "#526B7A"
coloc_colour <- "#C56635"

configs <- list(
  list(tag = "Figure_3b", input = "data/Figure_3b_eGene_or_eProgram_metrics.tsv",
       title = "PsychAD trans-eQTL",
       ids = c("FM_gene_program", "Coloc_gene_program"),
       labels = c("Fine-mapped trans-QTL (eGene + eProgram)",
                  "Colocalized trans-QTL (eGene + eProgram)"),
       offsets = c(FM_gene_program = 0.13, Coloc_gene_program = -0.13),
       height = 4.0,
       stem = "Figure_3b_PsychAD_eGene_or_eProgram_recall_precision"),
  list(tag = "Figure_S7b", input = "../../Supplementary_Figures/Supplementary_Figure_S7/data/Figure_S7b_three_modality_metrics.tsv",
       title = "PsychAD trans-eQTL",
       ids = c("FM_gene_program", "Coloc_gene_program", "Coloc_program"),
       labels = c("Fine-mapped trans-QTL (eGene + eProgram)",
                  "Colocalized trans-QTL (eGene + eProgram)",
                  "Colocalized trans-QTL (eProgram)"),
       offsets = c(FM_gene_program = 0.20, Coloc_gene_program = 0,
                   Coloc_program = -0.20),
       height = 4.6,
       stem = "../../Supplementary_Figures/Supplementary_Figure_S7/Figure_S7b_PsychAD_three_modality_recall_precision")
)

read_figure_data <- function(cfg) {
  d <- read.delim(file.path(here, cfg$input), check.names = FALSE,
                  stringsAsFactors = FALSE)
  stopifnot(
    nrow(d) == 6L * length(cfg$ids),
    setequal(unique(d$source_context), contexts),
    setequal(unique(d$source), cfg$ids),
    all(table(d$source_context, d$source) == 1L),
    all(d$scope == "celltype_matched_exclude_chr17"),
    all(as.numeric(d$source_min_pv_cutoff) == 1e-5),
    all(d$n_psychad_reported_variants == 92574L),
    all(abs(d$recall - d$n_target_shared_variants /
              d$n_psychad_target_variants) < 1e-12),
    all(abs(d$conditional_precision - d$n_target_shared_variants /
              d$n_reported_shared_variants) < 1e-12),
    all(abs(d$fm_to_coloc_variant_ratio -
              d$n_fm_variants / d$n_coloc_variants) < 1e-12),
    all(abs(d$size_adjusted_precision -
              d$conditional_precision / d$applied_divisor) < 1e-12),
    all(d$applied_divisor[d$source != cfg$ids[1]] == 1),
    all(abs(d$applied_divisor[d$source == cfg$ids[1]] -
              d$fm_to_coloc_variant_ratio[d$source == cfg$ids[1]]) < 1e-12)
  )
  d$method <- factor(cfg$labels[match(d$source, cfg$ids)],
                     levels = cfg$labels)
  d$y_pos <- 7 - match(d$source_context, contexts) +
    unname(cfg$offsets[d$source])
  d
}

make_forest <- function(d, metric, lower, upper, panel_title, x_max) {
  x <- d
  x$estimate <- 100 * x[[metric]]
  x$lower <- 100 * x[[lower]]
  x$upper <- 100 * x[[upper]]
  stopifnot(all(is.finite(x$estimate)), all(is.finite(x$lower)),
            all(is.finite(x$upper)), all(x$lower >= 0),
            all(x$lower <= x$estimate), all(x$estimate <= x$upper),
            all(x$upper <= x_max))
  method_colours <- setNames(c(fm_colour, coloc_colour, "#2C8C7D")
                             [seq_along(levels(d$method))], levels(d$method))
  method_shapes <- setNames(c(16, 17, 15)[seq_along(levels(d$method))],
                            levels(d$method))

  ggplot(x, aes(y = y_pos, colour = method, shape = method)) +
    geom_hline(yintercept = 1:6, colour = "#E9EDEF", linewidth = 0.35) +
    geom_segment(aes(x = lower, xend = upper, yend = y_pos),
                 linewidth = 0.75, show.legend = FALSE) +
    geom_segment(aes(x = lower, xend = lower,
                     y = y_pos - 0.06, yend = y_pos + 0.06),
                 linewidth = 0.7, show.legend = FALSE) +
    geom_segment(aes(x = upper, xend = upper,
                     y = y_pos - 0.06, yend = y_pos + 0.06),
                 linewidth = 0.7, show.legend = FALSE) +
    geom_point(aes(x = estimate), size = 2.7, show.legend = TRUE) +
    scale_colour_manual(values = method_colours, name = NULL) +
    scale_shape_manual(values = method_shapes, name = NULL) +
    scale_x_continuous(limits = c(0, x_max), breaks = seq(0, x_max, 5),
                       labels = function(v) paste0(v, "%"),
                       expand = expansion(mult = c(0, 0))) +
    scale_y_continuous(limits = c(0.5, 6.5), breaks = 1:6,
                       labels = rev(unname(context_labels[contexts])),
                       expand = expansion(mult = c(0, 0))) +
    labs(x = panel_title, y = NULL) +
    theme_classic(base_size = 11, base_family = "Arial") +
    theme(axis.line = element_line(linewidth = 0.4, colour = "#27363E"),
          axis.ticks = element_line(linewidth = 0.35, colour = "#27363E"),
          axis.ticks.y = element_blank(),
          axis.text = element_text(size = 10.5, colour = "#27363E"),
          axis.title.x = element_text(size = 11, colour = "#27363E",
                                      margin = margin(t = 7)),
          legend.position = "bottom",
          legend.text = element_text(size = 10.5),
          legend.key.width = grid::unit(11, "pt"),
          legend.key.height = grid::unit(10, "pt"),
          plot.margin = margin(8, 12, 5, 8))
}

draw_figure <- function(cfg) {
  d <- read_figure_data(cfg)
  recall <- make_forest(d, "recall", "recall_ci_low", "recall_ci_high",
                        "Recall", 20)
  precision <- make_forest(d, "size_adjusted_precision",
                           "size_adjusted_precision_ci_low",
                           "size_adjusted_precision_ci_high",
                           "Precision", 40)
  legend_plot <- recall + guides(
    colour = guide_legend(ncol = 1, byrow = TRUE),
    shape = guide_legend(ncol = 1, byrow = TRUE)
  )
  # cowplot measures legend text before the export device opens. Use an Arial
  # Cairo device for those measurements as well as for the final exports.
  metric_path <- tempfile(fileext = ".pdf")
  grDevices::cairo_pdf(metric_path, width = 7.2, height = cfg$height,
                       family = "Arial", bg = "white")
  legend <- cowplot::get_legend(legend_plot)
  panels <- cowplot::plot_grid(
    recall + theme(legend.position = "none"),
    precision + theme(legend.position = "none", axis.text.y = element_blank()),
    nrow = 1, align = "h", axis = "tb", rel_widths = c(1, 1)
  )
  combined <- cowplot::plot_grid(
    cowplot::ggdraw() + cowplot::draw_label(cfg$title, fontface = "plain",
                                           fontfamily = "Arial", size = 15,
                                           colour = "#27363E"),
    panels, legend, ncol = 1, rel_heights = c(0.10, 1, 0.25)
  )
  grDevices::dev.off()
  unlink(metric_path)
  stem <- file.path(here, cfg$stem)
  w <- 7.2
  h <- cfg$height
  grDevices::cairo_pdf(paste0(stem, ".pdf"), width = w, height = h,
                       family = "Arial", bg = "white")
  print(combined)
  grDevices::dev.off()
  if (requireNamespace("svglite", quietly = TRUE)) {
    svglite::svglite(paste0(stem, ".svg"), width = w, height = h,
                     bg = "white")
    print(combined)
    grDevices::dev.off()
  } else if (requireNamespace("unigd", quietly = TRUE)) {
    unigd::ugd(width = w * 72, height = h * 72, bg = "white")
    print(combined)
    writeLines(unigd::ugd_render(as = "svg"), paste0(stem, ".svg"))
    grDevices::dev.off()
  } else {
    stop("svglite or unigd is required for editable SVG output")
  }
  ragg::agg_png(paste0(stem, ".png"), width = w, height = h,
                units = "in", res = 600, background = "white")
  print(combined)
  grDevices::dev.off()
  ragg::agg_tiff(paste0(stem, ".tiff"), width = w, height = h,
                 units = "in", res = 600, compression = "lzw",
                 background = "white")
  print(combined)
  grDevices::dev.off()
  message(cfg$tag, ": ", stem, ".svg")
}

invisible(lapply(configs, draw_figure))
