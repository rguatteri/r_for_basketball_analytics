# Basketball Analytics in R: Lega Basket Serie A 2026/2027

This project analyses the first nine rounds of the 2026/2027 Lega Basket Serie A (LBA) regular season using R and [BasketballAnalyzeR](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html). It compares the 16 league teams and takes a closer look at Pallacanestro Reggiana (`Reggio Emilia` in the data), both game by game and against the average profiles of teams it had and had not yet faced.

## Background and data

The project starts from team box scores obtained through the [official LBA calendar](https://www.legabasket.it/calendario). The data preparation workflow covers 72 fixtures and produces six CSVs at team, opponent, and player levels. The repository includes these prepared inputs and the saved analytical outputs; it does not include the raw box-score exports.

The analyses use methods from [Paola Zuccolotto and Marica Manisera’s Basketball Data Science: With Applications in R](https://www.routledge.com/Basketball-Data-Science-With-Applications-in-R/Zuccolotto-Manisera/p/book/9781138600799), the book that accompanies [BasketballAnalyzeR](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html). This is a descriptive snapshot based on box scores, not a full-season evaluation or a causal analysis.

## Repository contents

| Directory | Analysis | What the README covers |
|---|---|---|
| [`00_data/`](00_data/README.md) | Data preparation | How the raw exports become six BasketballAnalyzeR-style datasets, with a column dictionary for each CSV. |
| [`01_pace_rtgs_ff/`](01_pace_rtgs_ff/README.md) | Pace, ratings, and Four Factors | Who played fastest, how teams performed per possession, and where Reggiana differed from its opponent groups. |
| [`02_sc_reb_stocks/`](02_sc_reb_stocks/README.md) | Scoring, rebounding, and stocks | How points, rebounds, steals, and blocks break down by team, opponent, fixture, and player. |
| [`03_ast/`](03_ast/README.md) | Assists, turnovers, and scoring | How playmaking, ball security, and scoring vary across teams and players, with game-by-game results for Reggiana. |
| [`04_player_profile/`](04_player_profile/README.md) | Player profiles | Standardised radial plots for league leaders and Reggiana players. |
| [`05_inequality/`](05_inequality/README.md) | Within-team inequality | Lorenz curves and Gini coefficients for scoring, rebounding, and assists, with cumulative contributions at the extremes. |
| [`06_patterns/`](06_patterns/README.md) | Correlation and similarity | Correlation matrices, a scatterplot matrix, and player and team similarity maps using nonmetric multidimensional scaling. |

Each folder README explains the inputs and workflow, then reproduces the original R script comments in expandable sections. The analysis folders display every saved plot and, where applicable, show the exported CSV results as Markdown tables.

## Pallacanestro Reggiana at a glance

- **Pace and efficiency:** Reggiana ranked third in offensive pace, but 13th in offensive rating (107.24) and net rating (−4.16) in the [ratings analysis](01_pace_rtgs_ff/README.md#results-and-interpretation).
- **Production and possession:** Reggiana averaged 83.33 points and 35.78 rebounds against its opponents’ 86.00 points and 39.89 rebounds in the [composition analysis](02_sc_reb_stocks/README.md#results-and-interpretation). Its assist-to-turnover ratio was 1.30, compared with 1.08 for its opponents in the same fixtures, in the [assists analysis](03_ast/README.md#results-and-interpretation).
- **Distribution of contributions:** Reggiana had the league’s lowest rebounding inequality among each team’s top eight rebounders (Gini index 16.23%). Its assist inequality ranked third-lowest among each team’s top five assist providers, as shown in the [inequality analysis](05_inequality/README.md#results-and-interpretation).

## Dependencies

| R package | Used in |
|---|---|
| [BasketballAnalyzeR](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html) | All six analysis scripts |
| `dplyr` | Data preparation and all six analyses |
| `stringr` | Data preparation |
| `gridExtra` | Pace and Four Factors; scoring, rebounding, and stocks |
| `cowplot` | Pace and Four Factors; player profiles; inequality; patterns |
| `ggnetwork`, `ggplotify` | Inequality and patterns |

`ggplot2` functions are used through BasketballAnalyzeR’s dependency on `ggplot2`. Installing the packages below also installs the required dependencies.

### Installation

```r
install.packages(c(
  "BasketballAnalyzeR", "dplyr", "stringr", "gridExtra",
  "cowplot", "ggnetwork", "ggplotify"
))
```

## How to run

1. Open the R script for the analysis you want to run in R or RStudio. The prepared inputs are already in [`00_data/`](00_data/README.md).
2. Replace each `read.csv()` placeholder with the **actual local path** to the corresponding CSV. For example, set `tbox_lba <- read.csv("/your/local/path/r_for_basketball_analytics/00_data/tbox_lba.csv")` using your own path.
3. To save new exports, also edit the plot and table output paths and make sure the target directories exist. Consult the folder README for any script-specific instructions, especially the [inequality script’s setup note](05_inequality/README.md#how-to-run).
4. Run the analysis. To reproduce the data preparation instead, start with the [raw-input instructions](00_data/README.md#source-and-workflow); that workflow requires separately collected box scores.

The preparation script also notes that `RNGkind(sample.kind = "Rounding")` is intended for reproducing figures from the accompanying book. It is not required for this project’s preparation workflow.

## Author

[Riccardo Guatteri](https://github.com/rguatteri) developed this project and the R scripts. The folder READMEs document the workflow and point to the original scripts and outputs for each analysis.
