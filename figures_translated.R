# figures_translated.R
# ---------------------------------------------------------------
# Presentation helper — NOT part of the original coursework.
# Regenerates the same charts as analysis.R but with English and
# Spanish labels, for the bilingual README. The statistics are
# identical; only the plot labels change.
# Original analysis (comments & labels in Catalan): analysis.R
# ---------------------------------------------------------------

# 1. Data (same source and cleaning as analysis.R)
dades <- read.csv2("dadesidescat.csv", skip = 6, check.names = FALSE)
names(dades)[1] <- "Territori"

cereals   <- dades[["Cereals per a gra"]]
llenyosos <- dades[["Conreus llenyosos a l'aire lliure"]]
pastures  <- dades[["Terres pastures permanents"]]

# 2. Palette (same earth tones as analysis.R)
col_cereals   <- "#7A8F3B"
col_llenyosos <- "#8B5E3C"
col_pastures  <- "#355E3B"
col_borde     <- "#4A3B2A"
colors_terra  <- c(col_cereals, col_llenyosos, col_pastures)

# 3. Summary statistics (same as analysis.R)
mitjanes    <- c(mean(cereals, na.rm = TRUE),   mean(llenyosos, na.rm = TRUE),   mean(pastures, na.rm = TRUE))
medianes    <- c(median(cereals, na.rm = TRUE), median(llenyosos, na.rm = TRUE), median(pastures, na.rm = TRUE))
variancies  <- c(var(cereals, na.rm = TRUE),    var(llenyosos, na.rm = TRUE),    var(pastures, na.rm = TRUE))
desviacions <- c(sd(cereals, na.rm = TRUE),     sd(llenyosos, na.rm = TRUE),     sd(pastures, na.rm = TRUE))
rangs       <- c(diff(range(cereals, na.rm = TRUE)),
                 diff(range(llenyosos, na.rm = TRUE)),
                 diff(range(pastures, na.rm = TRUE)))
coeficients <- desviacions / mitjanes
iqrs        <- c(IQR(cereals, na.rm = TRUE), IQR(llenyosos, na.rm = TRUE), IQR(pastures, na.rm = TRUE))

# 4. One plotting routine, called once per language
make_figures <- function(L, outdir) {
  dir.create(outdir, showWarnings = FALSE, recursive = TRUE)

  bar <- function(file, values, main, ylab, logy = FALSE) {
    png(file.path(outdir, file), width = 1000, height = 650)
    par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))
    barplot(values, names.arg = L$cats, main = main, ylab = ylab, las = 1,
            cex.names = 0.9, cex.lab = 1.3, col = colors_terra, border = col_borde,
            col.main = col_borde, col.lab = col_borde,
            log = if (logy) "y" else "")
    dev.off()
  }

  bar("means.png",    mitjanes,    L$means,    L$ylab_ha)
  bar("medians.png",  medianes,    L$medians,  L$ylab_ha)
  bar("variance.png", variancies,  L$variance, L$ylab_var, logy = TRUE)
  bar("std_dev.png",  desviacions, L$std,      L$ylab_ha)
  bar("range.png",    rangs,       L$range,    L$ylab_ha)
  bar("cv.png",       coeficients, L$cv,       L$ylab_cv)
  bar("iqr.png",      iqrs,        L$iqr,      L$ylab_ha)

  # combined box plot
  png(file.path(outdir, "boxplots.png"), width = 1000, height = 650)
  par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))
  boxplot(cereals, llenyosos, pastures, names = L$cats, main = L$box, ylab = L$ylab_ha,
          las = 1, col = colors_terra, border = col_borde,
          col.main = col_borde, col.lab = col_borde)
  dev.off()
}

# 5. Label sets
labels_en <- list(
  cats     = c("Cereals", "Woody\ncrops", "Permanent\npastures"),
  means    = "Mean surface by land type",
  medians  = "Median surface by land type",
  variance = "Variance by land type",
  std      = "Standard deviation by land type",
  range    = "Range by land type",
  cv       = "Coefficient of variation",
  iqr      = "Interquartile range (IQR)",
  box      = "Distribution by land type (box plots)",
  ylab_ha  = "Surface (hectares)",
  ylab_var = "Variance (log scale)",
  ylab_cv  = "Coefficient of variation"
)

labels_es <- list(
  cats     = c("Cereales", "Cultivos\nleñosos", "Pastos\npermanentes"),
  means    = "Superficie media por tipo de suelo",
  medians  = "Superficie mediana por tipo de suelo",
  variance = "Varianza por tipo de suelo",
  std      = "Desviación típica por tipo de suelo",
  range    = "Rango por tipo de suelo",
  cv       = "Coeficiente de variación",
  iqr      = "Rango intercuartílico (IQR)",
  box      = "Distribución por tipo de suelo (diagramas de caja)",
  ylab_ha  = "Superficie (hectáreas)",
  ylab_var = "Varianza (escala log.)",
  ylab_cv  = "Coeficiente de variación"
)

# 6. Generate
make_figures(labels_en, "figures/en")
make_figures(labels_es, "figures/es")
cat("Done: figures/en and figures/es\n")
