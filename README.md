# Organic Farming in Catalonia — Statistics in R

A university statistics project: a full **descriptive and inferential** analysis, written in base R, of how organic-farming land is distributed across Catalonia, using real open data from **[Idescat](https://www.idescat.cat/indicadors/?id=aec&n=15958&lang=en)** (the Statistical Institute of Catalonia), 2020.

No external packages — everything runs on base R. Charts are provided in **English, Spanish and the original Catalan** (`figures/en`, `figures/es`, `figures/ca`).

---

## The question

For three land-use types, how is **organic-farming surface** distributed across Catalan territories, and are the differences between them statistically meaningful?

The three variables (surface in **hectares**, 2020):
- **Cereals for grain**
- **Open-air woody crops** (vineyards, olive/fruit groves…)
- **Permanent pastures**

## The data

- **Source:** Idescat — *Superfície d'agricultura ecològica. Per tipus* (indicator [15958](https://www.idescat.cat/indicadors/?id=aec&n=15958&lang=en)), 2020.
- **Unit of observation:** 55 territorial units as published by Idescat — the 42 *comarques* plus 13 aggregated rows (8 *àmbits*, the 4 provinces and the Catalonia total).
- `dadesidescat.csv` — the raw download, included as-is.

## Method

- **Descriptive statistics** per variable: mean, median, mode, variance, standard deviation, range, coefficient of variation, quartiles and interquartile range.
- **Visualisation:** grouped bar charts (with a log scale for variance) and box plots, using a custom earth-tone palette.
- **Inferential statistics:**
  - 95% confidence interval for the mean surface of permanent pastures (one-sample *t*-test).
  - A paired, one-sided *t*-test comparing permanent pastures vs. woody crops.

## Key findings

**1. Organic farmland is very unevenly distributed.** For every land type the mean sits far above the median (e.g. permanent pastures: mean ≈ **7,703 ha** vs. median **597 ha**) and the coefficient of variation is above 2 — the standard deviation is more than twice the mean. A handful of territories concentrate most of the organic surface.

| Land type | Mean (ha) | Median (ha) | Std. dev. (ha) | CV | Max (ha) |
|---|--:|--:|--:|--:|--:|
| Cereals for grain | 555 | 221 | 1,155 | 2.08 | 7,630 |
| Woody crops | 2,551 | 335 | 5,633 | 2.21 | 35,076 |
| Permanent pastures | 7,703 | 597 | 19,154 | 2.49 | 105,921 |

**2. Permanent pastures carry significantly more organic surface than woody crops.** Paired one-sided *t*-test: mean difference ≈ **5,152 ha**, *t* = 2.33, df = 54, **p = 0.012**.

**3.** 95% confidence interval for the mean organic pasture surface per territory: **[2,525 ha, 12,881 ha]**.

## Charts

*(English shown below; the same charts in Spanish are in `figures/es`, and the original Catalan in `figures/ca`.)*

Mean surface by land type — permanent pastures lead:

![Mean surface by land type](figures/en/means.png)

Box plots — the extreme spread and the outliers driving the skew:

![Box plots of the three land types](figures/en/boxplots.png)

Coefficient of variation — dispersion is above 2 for all three:

![Coefficient of variation](figures/en/cv.png)

## Notes & scope

- The goal was to apply the full introductory-statistics toolkit — central tendency, dispersion, quantiles, a confidence interval and a hypothesis test — to a real dataset, not to publish research.
- The 55 rows are the territorial units exactly as Idescat publishes them. Because the 13 aggregated rows (àmbits, provinces, the Catalonia total) are **sums of the comarques**, the observations are **not fully independent** and the aggregates act as heavy outliers — visible in the box plots and the high coefficients of variation. A natural next step would be to restrict the analysis to the 42 comarques.

## Run it

Requires R (developed on 4.6.0), base packages only.

```bash
Rscript analysis.R            # the analysis + Catalan charts (writes PNGs to the working dir)
Rscript figures_translated.R  # redraws the charts with English/Spanish labels into figures/
```

`analysis.R` reads `dadesidescat.csv` and writes its charts (Catalan labels) to the working directory; the committed originals are kept in `figures/ca`. `figures_translated.R` is a presentation helper that redraws the same charts with English and Spanish labels into `figures/en` and `figures/es`.

## Contents

| File | What it is |
|---|---|
| `analysis.R` | The full analysis (base R) — original coursework, comments in Catalan. |
| `figures_translated.R` | Presentation helper: the same charts with English/Spanish labels. |
| `dadesidescat.csv` | Raw Idescat data, 2020. |
| `report-ca.pdf` | The original written report (in Catalan). |
| `figures/` | Charts by language: `en`, `es`, `ca`. |

---

## En castellano

Proyecto universitario de estadística: análisis **descriptivo e inferencial** en R base sobre cómo se reparte la **superficie de agricultura ecológica** en Catalunya (datos abiertos de [Idescat](https://www.idescat.cat/indicadors/?id=aec&n=15958&lang=es), 2020), para tres usos del suelo: cereales de grano, cultivos leñosos y pastos permanentes.

**Hallazgos:**
1. El reparto es muy desigual: la media queda muy por encima de la mediana (pastos: media ≈ 7.703 ha vs. mediana 597 ha) y el coeficiente de variación supera 2 en los tres casos. Unas pocas comarcas concentran casi toda la superficie.
2. Los pastos permanentes tienen significativamente más superficie ecológica que los cultivos leñosos (t-test pareado de una cola: diferencia media ≈ 5.152 ha, p = 0,012).
3. IC del 95% para la media de pastos: [2.525, 12.881] ha.

**Gráficos** (en español, en `figures/es`):

![Superficie media por tipo de suelo](figures/es/means.png)

![Distribución por tipo de suelo](figures/es/boxplots.png)

![Coeficiente de variación](figures/es/cv.png)

**Alcance:** el objetivo era aplicar toda la caja de herramientas de estadística descriptiva e inferencial a datos reales. Las 55 filas son las unidades territoriales tal como las publica Idescat: 42 comarcas + 13 agregados (àmbits, provincias y el total de Catalunya). Como los agregados son sumas de las comarcas, las observaciones no son del todo independientes (de ahí los outliers); un siguiente paso natural sería restringir el análisis a las 42 comarcas.

**Ejecutar:** `Rscript analysis.R` (análisis + gráficos en catalán) y `Rscript figures_translated.R` (gráficos en inglés y español). R base, sin paquetes externos.

---

*Author: Àlex Martos ([@Arekusumt](https://github.com/Arekusumt)) · Data © Idescat, reused under their open-data terms · Code released under the [MIT License](LICENSE).*
