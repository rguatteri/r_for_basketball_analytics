# R for Basketball Analytics: Lega Basket Serie A 2026/2027

This repository contains the results of analyses conducted on data covering the first 12 rounds of the 2026/2027 Lega Basket Serie A (LBA) regular season. Using R and `BasketballAnalyzeR`, the analyses compare the 16 league teams and take a closer look at Pallacanestro Reggiana (`Reggio Emilia` in the data), both game-by-game and against the average profiles of teams it has and has not yet faced.

## Background and Data

The project uses methods from [Paola Zuccolotto and Marica Manisera’s Basketball Data Science: With Applications in R](https://bodai.unibs.it/bdsports/bds1/), the book that accompanies [BasketballAnalyzeR](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html). The analyses adapts the methods and tools presented throughout the book to LBA data, retrieved from team box scores obtained through the [official LBA calendar](https://www.legabasket.it/calendario). The data preparation workflow (extensively explained in [`00_data`](00_data/)) covers 96 fixtures and produces six CSVs at team-, opponent-, and player-level. The repository includes these prepared inputs and the saved analytical outputs; it does not include the raw box-score exports.

### Pallacanestro Reggiana at a Glance

- **Pace and Efficiency:** Pallacanestro Reggiana ranks 7th in Offensive Pace (PACE Off ≈ 1.94) and Defensive Rating (DRtg ≈ 114), but second to last in Offensive Rating (≈ 106) and 14th in Net Rating (≈ -8.1) league-wide; additionally, it ranks last in Offensive Effective Field Goal Percentage (eFG% Off ≈ 49.9%, the only LBA team recording eFG% Off < 50%), 13th in Offensive Rebounding Percentage (REB% Off ≈ 30.9%), and second to last in Offensive Free Throw Rate (FT Rate Off ≈ 20.3) league-wide;
- **Production and Possession:** Pallacanestro Reggiana averaged ≈ 81.8 points and ≈ 36.2 rebounds (ranking 14th and 12th league-wide, respectively) against its opponents’ 87.5 points and 41 rebounds (ranking 10th and last league-wide, respectively); furthermore, it ranks second to last in two-point field goal percentage (P2% ≈ 51.1%), 13th in three-point field goal percentage (P3% ≈ 32.2%), and last in free throw percentage (FT% ≈ 68.6%) league-wide; additionally, it ranks 12th in terms of assist-to-turnover ratio (AST/TO ≈ 1.31); to make up for it, the team ranks second in steals and third in blocks per game (STL ≈ 7.5, BLK ≈ 3.1) league-wide;
- **Distribution of Contributions:** among each team’s top eight contributors, Pallacanestro Reggiana ranks 10th in terms of scoring inequality (≈ 21.3%), has the league’s 6th-lowest rebounding inequality (≈ 18.8%); additionally, it records the 4th-lowest assist inequality (≈ 23%) among each team’s top five assist providers;
- **Statistical Leaders:** Jaylen Barford leads the team in scoring, averaging 16.5 points per game and ranking 10th league-wide; Derek Ogbeide averages ≈ 5.6 rebounds per game, leading the team and ranking 15th league-wide; Speedy Smith leads in terms of assists, recording ≈ 5.4 per game and ranking 12th in the league; JT Thor leads the team in steals and blocks (STOCKS) combined, averaging ≈ 1.9 per game (including ≈ 1.2 blocks per game, ranking 5th league-wide).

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
