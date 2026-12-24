# R for Basketball Analytics: Lega Basket Serie A 2026/2027

This repository contains the results of analyses conducted on data covering the first nine rounds of the 2026/2027 Lega Basket Serie A (LBA) regular season. Using R and `BasketballAnalyzeR`, the analyses compare the 16 league teams and take a closer look at Pallacanestro Reggiana (`Reggio Emilia` in the data), both game-by-game and against the average profiles of teams it has and has not yet faced.

## Background and Data

The project use methods from [Paola Zuccolotto and Marica Manisera’s Basketball Data Science: With Applications in R](https://bodai.unibs.it/bdsports/bds1/), the book that accompanies [BasketballAnalyzeR](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html). The analyses adapts the methods and tools presented throughout the book to LBA data, retrieved from team box scores obtained through the [official LBA calendar](https://www.legabasket.it/calendario). The data preparation workflow (extensively explained in [`00_data`](00_data/)) covers 72 fixtures and produces six CSVs at team-, opponent-, and player-level. The repository includes these prepared inputs and the saved analytical outputs; it does not include the raw box-score exports.

### Pallacanestro Reggiana at a Glance

- **Pace and Efficiency:** Pallacanestro Reggiana ranked third in Offensive Pace, but 13th in Offensive Rating (≈ 107.2) and Net Rating (≈ -4.2);
- **Production and Possession:** Pallacanestro Reggiana averaged ≈ 83.3 points and ≈ 35.8 rebounds against its opponents’ 86 points and ≈ 39.9 rebounds; its assist-to-turnover ratio was 1.30, compared with 1.08 for its opponents in the same fixtures;
- **Distribution of Contributions:** Pallacanestro Reggiana had the league’s lowest rebounding inequality among each team’s top eight rebounders (≈ 16.2%); its assist inequality ranked third-lowest among each team’s top five assist providers.

## Repository Contents

| Directory | Analysis | Purpose |
|---|---|---|
| [`00_data`](00_data/) | Data Preparation | How raw box score imports become six `BasketballAnalyzeR`-style datasets, with a column dictionary for each CSV |
| [`01_pace_rtgs_ff`](01_pace_rtgs_ff/) | Pace, Ratings, and Four Factors | Who played fastest, how teams performed per possession, and where Pallacanestro Reggiana differed from its opponent groups |
| [`02_sc_reb_stocks`](02_sc_reb_stocks/) | Scoring, Rebounding, and Stocks | How points, rebounds, steals, and blocks break down by team, opponent, fixture, and player |
| [`03_ast`](03_ast/) | Assists, Turnovers, and Scoring | How playmaking, ball security, and scoring vary across teams and players, with game-by-game results for Pallacanestro Reggiana |
| [`04_player_profile`](04_player_profile/) | Player Profiles | Standardised radial plots for league leaders and Pallacanestro Reggiana players |
| [`05_inequality`](05_inequality/) | Within-Team Inequality | Lorenz curves and Gini coefficients for scoring, rebounding, and assists, with cumulative contributions at the extremes |
| [`06_patterns`](06_patterns/) | Correlation and Similarity | Correlation matrices, a scatterplot matrix, and player and team similarity maps using nonmetric multidimensional scaling |
| [`07_cluster_analysis`](07_cluster_analysis/) | Cluster Analysis | K-means clustering of teams based on the Four Factors, and agglomerative hierarchical clustering of players based on per-40-minute statistics |

## Dependencies

| R package | Used in |
|---|---|
| `BasketballAnalyzeR` | All seven analysis scripts |
| `dplyr` | [`00_data.R`](00_data/00_data.R) and all seven analysis scripts |
| `stringr` | [`00_data.R`](00_data/00_data.R) |
| `gridExtra` | [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff/01_pace_rtgs_ff.R); [`02_sc_reb_stocks.R`](02_sc_reb_stocks/02_sc_reb_stocks.R) |
| `cowplot` | [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff/01_pace_rtgs_ff.R); [`04_player_profile.R`](04_player_profile/04_player_profile.R); [`05_inequality.R`](05_inequality/05_inequality.R); [`06_patterns.R`](06_patterns/06_patterns.R) |
| `ggnetwork` | [`05_inequality.R`](05_inequality/05_inequality.R); [`06_patterns.R`](06_patterns/06_patterns.R) |
| `ggplotify` | [`05_inequality.R`](05_inequality/05_inequality.R); [`06_patterns.R`](06_patterns/06_patterns.R); [`07_cluster_analysis.R`](07_cluster_analysis/07_cluster_analysis.R) |
| `dendextend` | [`07_cluster_analysis.R`](07_cluster_analysis/07_cluster_analysis.R) |

> **N.B.** `ggplot2` functions are used through BasketballAnalyzeR’s dependency on `ggplot2`.

### Installation

```r
install.packages(c(
  "BasketballAnalyzeR", "dplyr", "stringr", "gridExtra",
  "cowplot", "ggnetwork", "ggplotify", "dendextend"
))
```

## How to Run

1. Open the R script for the analysis you want to run in R or RStudio; the prepared inputs are already in [`00_data/`](00_data);
2. Replace each `read.csv()` placeholder with the **actual local path** to the corresponding CSV;
3. To save new exports, also edit the plot and table output paths and make sure the target directories exist; consult the folder README for any script-specific instructions;
4. Run the analysis.

To reproduce the data preparation workflow, consult the README of [`00_data`](00_data/); that workflow requires separately collected box scores.

> **N.B.** Running `RNGkind(sample.kind = "Rounding")` (which sets the Random Number Generator [RNG] state for random number generation in R) at the beginning of the session is required to reproduce the figures included in the book, as per `BasketballAnalyzeR`'s recommendation. However, this is not strictly required to reproduce the analyses presented in this project.
