
# Pràctica d'Estadística - Superfície d'agricultura ecològica


# ------------------------------------------------------------
# 1. Carregar les dades
# ------------------------------------------------------------

dades <- read.csv2("dadesidescat.csv",
                   skip = 6,
                   check.names = FALSE)

names(dades)[1] <- "Territori"

# Comprovacions inicials
head(dades)
names(dades)
str(dades)

# ------------------------------------------------------------
# 2. Definir les tres variables que estudiarem
# ------------------------------------------------------------

cereals <- dades[["Cereals per a gra"]]

llenyosos <- dades[["Conreus llenyosos a l'aire lliure"]]

pastures <- dades[["Terres pastures permanents"]]

summary(cereals)
summary(llenyosos)
summary(pastures)

# 3. Paleta de colors per als gràfics


col_cereals <- "#7A8F3B"      # verd oliva
col_llenyosos <- "#8B5E3C"    # marró terra
col_pastures <- "#355E3B"     # verd fosc

col_borde <- "#4A3B2A"
colors_terra <- c(col_cereals, col_llenyosos, col_pastures)
# ============================================================
# VARIABLES
# ============================================================
# MITJANA
# ============================================================

mitjana_cereals <- mean(cereals, na.rm = TRUE)
mitjana_llenyosos <- mean(llenyosos, na.rm = TRUE)
mitjana_pastures <- mean(pastures, na.rm = TRUE)

mitjana_cereals
mitjana_llenyosos
mitjana_pastures

mitjanes <- c(mitjana_cereals,
              mitjana_llenyosos,
              mitjana_pastures)

names(mitjanes) <- c("Cereals",
                     "Conreus llenyosos",
                     "Pastures permanents")

png("mitjanes.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(mitjanes,
        main = "Comparacio de les mitjanes",
        ylab = "Superficie mitjana\n(hectarees)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# MEDIANA
# ============================================================

mediana_cereals <- median(cereals, na.rm = TRUE)
mediana_llenyosos <- median(llenyosos, na.rm = TRUE)
mediana_pastures <- median(pastures, na.rm = TRUE)

mediana_cereals
mediana_llenyosos
mediana_pastures

medianes <- c(mediana_cereals,
              mediana_llenyosos,
              mediana_pastures)

names(medianes) <- c("Cereals",
                     "Conreus llenyosos",
                     "Pastures permanents")

png("medianes.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(medianes,
        main = "Comparacio de les medianes",
        ylab = "Superficie mediana\n(hectarees)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# MODA
# ============================================================

moda_cereals <- as.numeric(names(which.max(table(cereals))))
moda_llenyosos <- as.numeric(names(which.max(table(llenyosos))))
moda_pastures <- as.numeric(names(which.max(table(pastures))))

moda_cereals
moda_llenyosos
moda_pastures

# Freqüència màxima de cada variable
max(table(cereals))
max(table(llenyosos))
max(table(pastures))

# ============================================================
# VARIÀNCIA
# ============================================================

variancia_cereals <- var(cereals, na.rm = TRUE)
variancia_llenyosos <- var(llenyosos, na.rm = TRUE)
variancia_pastures <- var(pastures, na.rm = TRUE)

variancia_cereals
variancia_llenyosos
variancia_pastures

variancies <- c(variancia_cereals,
                variancia_llenyosos,
                variancia_pastures)

names(variancies) <- c("Cereals",
                       "Conreus llenyosos",
                       "Pastures permanents")

png("variancies2.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(variancies,
        main = "Comparacio de les variancies",
        ylab = "Variancia\n(escala logaritmica)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        log = "y",
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# DESVIACIÓ TÍPICA
# ============================================================

desv_cereals <- sd(cereals, na.rm = TRUE)
desv_llenyosos <- sd(llenyosos, na.rm = TRUE)
desv_pastures <- sd(pastures, na.rm = TRUE)

desv_cereals
desv_llenyosos
desv_pastures

desviacions <- c(desv_cereals,
                 desv_llenyosos,
                 desv_pastures)

names(desviacions) <- c("Cereals",
                        "Conreus llenyosos",
                        "Pastures permanents")

png("desviacions.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(desviacions,
        main = "Comparacio de les desviacions tipiques",
        ylab = "Desviacio tipica\n(hectarees)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# RANG
# ============================================================

rang_cereals <- max(cereals, na.rm = TRUE) -
                min(cereals, na.rm = TRUE)

rang_llenyosos <- max(llenyosos, na.rm = TRUE) -
                  min(llenyosos, na.rm = TRUE)

rang_pastures <- max(pastures, na.rm = TRUE) -
                 min(pastures, na.rm = TRUE)

rang_cereals
rang_llenyosos
rang_pastures

rangs <- c(rang_cereals,
           rang_llenyosos,
           rang_pastures)

names(rangs) <- c("Cereals",
                  "Conreus llenyosos",
                  "Pastures permanents")

png("rangs.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(rangs,
        main = "Comparacio dels rangs",
        ylab = "Rang\n(hectarees)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# COEFICIENT DE VARIACIÓ
# ============================================================

coef_cereals <- sd(cereals, na.rm = TRUE) /
                mean(cereals, na.rm = TRUE)

coef_llenyosos <- sd(llenyosos, na.rm = TRUE) /
                  mean(llenyosos, na.rm = TRUE)

coef_pastures <- sd(pastures, na.rm = TRUE) /
                 mean(pastures, na.rm = TRUE)

coef_cereals
coef_llenyosos
coef_pastures

coeficients <- c(coef_cereals,
                 coef_llenyosos,
                 coef_pastures)

names(coeficients) <- c("Cereals",
                        "Conreus llenyosos",
                        "Pastures permanents")

png("coeficients.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(coeficients,
        main = "Comparacio dels coeficients de variacio",
        ylab = "Coeficient\nde variacio",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# QUARTILS
# ============================================================

quartils_cereals <- quantile(cereals, na.rm = TRUE)
quartils_llenyosos <- quantile(llenyosos, na.rm = TRUE)
quartils_pastures <- quantile(pastures, na.rm = TRUE)

quartils_cereals
quartils_llenyosos
quartils_pastures

# Boxplot conjunt
png("quartils.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

boxplot(cereals,
        llenyosos,
        pastures,
        names = c("Cereals",
                  "Conreus\nllenyosos",
                  "Pastures\npermanents"),
        main = "Comparacio dels quartils",
        ylab = "Superficie\n(hectarees)",
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# Boxplot de cereals
png("boxplot_cereals.png", width = 800, height = 550)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

boxplot(cereals,
        main = "Diagrama de caixa dels cereals",
        ylab = "Superficie\n(hectarees)",
        las = 1,
        cex.lab = 1.3,
        col = col_cereals,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# Boxplot de conreus llenyosos
png("boxplot_llenyosos.png", width = 800, height = 550)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

boxplot(llenyosos,
        main = "Diagrama de caixa dels conreus llenyosos",
        ylab = "Superficie\n(hectarees)",
        las = 1,
        cex.lab = 1.3,
        col = col_llenyosos,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# Boxplot de pastures permanents
png("boxplot_pastures.png", width = 800, height = 550)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

boxplot(pastures,
        main = "Diagrama de caixa de les pastures permanents",
        ylab = "Superficie\n(hectarees)",
        las = 1,
        cex.lab = 1.3,
        col = col_pastures,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# RANG INTERQUARTÍLIC
# ============================================================

iqr_cereals <- IQR(cereals, na.rm = TRUE)
iqr_llenyosos <- IQR(llenyosos, na.rm = TRUE)
iqr_pastures <- IQR(pastures, na.rm = TRUE)

iqr_cereals
iqr_llenyosos
iqr_pastures

iqrs <- c(iqr_cereals,
          iqr_llenyosos,
          iqr_pastures)

names(iqrs) <- c("Cereals",
                 "Conreus llenyosos",
                 "Pastures permanents")

png("iqr.png", width = 1000, height = 650)

par(mar = c(6, 7, 4, 2) + 0.1, mgp = c(4.5, 1, 0))

barplot(iqrs,
        main = "Comparacio dels rangs interquartilics",
        ylab = "Rang interquartilic\n(hectarees)",
        names.arg = c("Cereals",
                      "Conreus\nllenyosos",
                      "Pastures\npermanents"),
        las = 1,
        cex.names = 0.9,
        cex.lab = 1.3,
        col = colors_terra,
        border = col_borde,
        col.main = col_borde,
        col.lab = col_borde)

dev.off()

# ============================================================
# INTERVAL DE CONFIANÇA PER A LA MITJANA
# ============================================================

interval_pastures <- t.test(pastures,
                            conf.level = 0.95)

interval_pastures

# ============================================================
# CONTRAST D'HIPÒTESIS PARAMÈTRIC
# ============================================================

contrast_pastures_llenyosos <- t.test(pastures,
                                      llenyosos,
                                      alternative = "greater",
                                      paired = TRUE,
                                      conf.level = 0.95)

contrast_pastures_llenyosos
