#!/usr/bin/env Rscript

arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
stopifnot(length(arg) == 1L)
here <- dirname(normalizePath(sub("^--file=", "", arg)))

inputs <- list(
  list(tsv = "data/Figure_3b_eGene_or_eProgram_metrics.tsv",
       rds = "data/Figure_3b_eGene_or_eProgram_metrics.rds", n = 12L,
       sources = c("FM_gene_program", "Coloc_gene_program")),
  list(tsv = "../../Supplementary_Figures/Supplementary_Figure_S7/data/Figure_S7b_three_modality_metrics.tsv",
       rds = "../../Supplementary_Figures/Supplementary_Figure_S7/data/Figure_S7b_three_modality_metrics.rds",
       n = 18L,
       sources = c("FM_gene_program", "Coloc_gene_program", "Coloc_program"))
)

for (input in inputs) {
  d <- read.delim(file.path(here, input$tsv), check.names = FALSE)
  stopifnot(nrow(d) == input$n,
            setequal(unique(d$source), input$sources),
            length(unique(d$source_context)) == 6L,
            all(table(d$source_context, d$source) == 1L))
  saveRDS(d, file.path(here, input$rds), version = 3, compress = "xz")
}
