# Scoring, Rebounding, and Assist Inequality

This analysis uses `BasketballAnalyzeR::inequality()` to measure how concentrated (unequal) points, rebounds, and assists are among a team’s leading contributors. For each team and variable, the analysis quantifies inequality by computing Gini coefficients, which is an index whose value ranges from 0 to 100% (corresponding to equal distribution and maximal inequality, respectively). Additionally, inequality is graphically represented by means of Lorenz curves (showing the cumulative shares). Last, pairwise linear correlation (which is explored in much greater detail in [`06_patterns/`](../06_patterns/)) is investigated for scoring, rebounding, and assist inequality, along with the respective team totals and Four Factors.

> The Lorenz curve plots the fraction *y* of the variable (e.g., points scored) that is cumulatively referred to the bottom fraction *x* of the population. In other words, the Lorenz curve shows what percentage of selected players’ points was scored by the lowest-scoring *x*% of those players. Furthermore, two lines are usually added to the graph, representing the two distributions with perfect equality and maximal inequality, respectively; the area that lies between the line of equality and the Lorenz curve represents the so-called inequality area (the larger its size, the higher the inequality). The Gini coefficient can then be obtained as the ratio of the inequality area to the total area between the line of equality and that of inequality.

> ⚠️ It is recommended to include at most 8-9 players in the analysis, so as to consider just the fundamental lineups: including players who don't play much inflates inequality without a specific interpretative advantage. Similarly, comparisons among teams have to be made considering the same number of players for all teams.

## Contents

| File/Directory | Purpose |
|---|---|
| [`05_inequality.R`](05_inequality.R) | R script containing the complete analysis |
| [`plots_inequality/`](plots_inequality/) | 7 result PNG figures |
| [`tables_inequality/`](tables_inequality/) | 12 CSV result tables |

## Dependencies and Input Data

The `05_inequality.R` script requires `BasketballAnalyzeR`, `dplyr`, `cowplot`, `ggnetwork`, and `ggplotify`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv), and [`tbox_lba_full.csv`](../00_data/tables_data/tbox_lba_full.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Compare Like-Sized Groups Within Each Statistic:** take the eight highest contributors on each team for points and rebounds, and the five highest for assists; read the Lorenz curves from the lowest to the highest contributor among the selected players; compare Pallacanestro Reggiana with its opponent groups and the league-wide average.
- **Compare Team Totals and Efficiency:** plot each Gini index against the corresponding team total: in the scoring, rebounding, and assist plots, colour team labels by Offensive Effective Field Goal Percentage (eFG% Off), Offensive Rebounding Percentage (REB% Off), and Offensive Turnovers per Possession (TO Ratio Off), respectively.
- **Inspect the Extremes:** upon ranking teams by Gini index, show cumulative player contributions for the lowest- and highest-inequality teams in each category.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed` and `team_analyzed_title`.

# Results

## Scoring Inequality

Among each club’s eight leading scorers, Milano is the team with the lowest scoring inequality (Gini Index ≈ 14.1%), and the only team with scoring inequality < 15% along with BC Roma (which in turn is, as a side note, the team averaging the most points scored and conceded per game). On the other side, Treviso is the team with the highest scoring inequality (Gini Index ≈ 34.5%), and the only team with scoring inequality > 30% along with Trento (≈ 31.8%) ([`01_ineq_lorenz_pts.png`](plots_inequality/01_ineq_lorenz_pts.png); [`01_ineq_pts.csv`](tables_inequality/01_ineq_pts.csv)).

> **N.B.** When analyzing scoring inequality, a lower Gini index means that scoring was shared more evenly, not that a team scored more.

![Scoring Lorenz curves for all 16 teams](plots_inequality/01_ineq_lorenz_pts.png)

| Team | Gini Index (%) | Scoring Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 18.28 | 7 |
| Bologna | 15.32 | 3 |
| Cantù | 20.38 | 8 |
| Maxima Roma | 18.08 | 6 |
| Milano | 13.26 | 1 |
| Napoli | 20.45 | 9 |
| Reggio Emilia | 21.33 | 10 |
| Scafati | 22.89 | 11 |
| Tortona | 13.96 | 2 |
| Trento | 32.34 | 16 |
| Treviso | 29.03 | 14 |
| Trieste | 24.88 | 12 |
| Udine | 29.41 | 15 |
| Varese | 27.89 | 13 |
| Venezia | 17.96 | 5 |
| Verona | 16.52 | 4 |

Pallacanestro Reggiana ranked tenth at ≈ 20.8%, below the average scoring inequality of teams already faced (23.6%) but above that of teams still to face (≈ 19.2%) ([`02_ineq_pts_focus.csv`](tables_inequality/02_ineq_pts_focus.csv)).

| Team | AVG Scoring Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 21.33 |
| Teams Faced | 20.84 |
| Teams Yet To Face | 23.53 |
| League Average | 21.37 |

### Team Totals and Efficiency

The chart below jointly analyzes scoring inequality against the total points scored by each team, along with the respective eFG% Off ([`02_ineq_scatter_pts.png`](plots_inequality/02_ineq_scatter_pts.png)).

![Scoring inequality versus total points, coloured by offensive eFG%](plots_inequality/02_ineq_scatter_pts.png)

At a first glance, it seems that teams with higher scoring inequality record lower eFG% Off, and vice versa. However, please note this is just a general tendency. As a counter example, Varese and Trieste show the 4th- and 5th-highest scoring inequality, respectively (Gini Index ≈ 27.8% and ≈ 28%, respectively), yet they record the 4th- and 5th-highest eFG% Off, respectively (eFG% Off ≈ 54.8% and ≈ 54.2%, respectively). Furthermore, Venezia shows the 4th-lowest scoring inequality (Gini Index ≈ 16.6%), yet it records the 5th-lowest eFG% Off (51.5%).

> **N.B.** Average points scored per game are more commonly taken into account than total points scored, nevertheless I decided to plot the latter (which were used to compute scoring inequality in the first place). As a side note, the resulting scatter plot is visually identical regardless of using total points scored or average points per game. The same reasoning applies to total rebounds and total assists recorded by LBA teams.

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with scoring inequality lower than or equal to 20% averaged ≈ 91.8 points per game, while those with scoring inequality higher than 20% averaged ≈ 85.8. These findings seem to suggest that on average, teams with lower inequality tend to score more points per game. However, this is not true of every pairing. For instance, Treviso averages slightly more points than Milano despite relying more heavily on its leading scorers.

More in detail, when taking into account only the eight leading scorers, ≈ 48% of Milano's total points (627) were scored by four players (namely R.J. Cole with 108, Moses Wright with 106, Jason Burnell with 85, and Ousmane Diop with 73), as summarized in the table below ([`03_ineq_pts_min.csv`](tables_inequality/03_ineq_pts_min.csv)).

| Player | PTS | CPL | CPTS | CPL% | CPTS% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Devon Hall | 73 | 1 | 73 | 12.50 | 9.02 |
| Giampaolo Ricci | 79 | 2 | 152 | 25.00 | 18.79 |
| Darius Thompson | 92 | 3 | 244 | 37.50 | 30.16 |
| Ousmane Diop | 93 | 4 | 337 | 50.00 | 41.66 |
| Leandro Bolmaro | 102 | 5 | 439 | 62.50 | 54.26 |
| Jason Burnell | 105 | 6 | 544 | 75.00 | 67.24 |
| Moses Wright | 123 | 7 | 667 | 87.50 | 82.45 |
| R.J. Cole | 142 | 8 | 809 | 100.0 | 100.0 |

On the opposite side, DeWayne Russell and JP Macura (which scored 170 and 164 points, respectively) supplied ≈ 43% of the 771 points scored by Treviso’s eight leading scorers, as summarized in the table below ([`04_ineq_pts_max.csv`](tables_inequality/04_ineq_pts_max.csv)). By also including Alessandro Cappelletti (which scored 129 points), these three players scored ≈ 60% of those 771 points.

| Player | PTS | CPL | CPTS | CPL% | CPTS% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Alessandro Bertini | 48 | 1 | 48 | 12.50 | 5.08 |
| Selom Mawugbe | 56 | 2 | 104 | 25.00 | 11.01 |
| Darius Brown | 75 | 3 | 179 | 37.50 | 18.94 |
| Cheickh Niang | 98 | 4 | 277 | 50.00 | 29.31 |
| Jordan Bayehe | 103 | 5 | 380 | 62.50 | 40.21 |
| Isaiah Bigelow | 157 | 6 | 537 | 75.00 | 56.83 |
| Charles Brown | 176 | 7 | 713 | 87.50 | 75.45 |
| Quincy Olivari | 232 | 8 | 945 | 100.0 | 100.0 |

## Rebounding Inequality

Among each club’s eight leading rebounders, Pallacanestro Reggiana (Reggio Emilia) is the team with the lowest rebounding inequality (Gini Index ≈ 16.2%), and and one out of the four LBA teams with rebounding inequality < 20% (the other three being Milano, BC Roma, and Trento, with Gini Index ≈ 16.9%, ≈ 17.3%, and ≈ 19.5%, respectively). On the other side, Verona is by far the team with the highest rebounding inequality (Gini Index ≈ 37.2%), and the only team with rebounding inequality > 30% along with Scafati (Gini Index ≈ 30.6%). These two teams, along with Trieste (Gini Index ≈ 28.1%) are the only three LBA teams with rebounding inequality > 25% ([`03_ineq_lorenz_reb.png`](plots_inequality/03_ineq_lorenz_reb.png); [`05_ineq_reb.csv`](tables_inequality/05_ineq_reb.csv)).

![Rebounding Lorenz curves for all 16 teams](plots_inequality/03_ineq_lorenz_reb.png)

| Team | Gini Index (%) | Rebounding Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 18.74 | 5 |
| Bologna | 22.79 | 10 |
| Cantù | 17.71 | 3 |
| Maxima Roma | 22.89 | 11 |
| Milano | 14.38 | 1 |
| Napoli | 15.17 | 2 |
| Reggio Emilia | 18.78 | 6 |
| Scafati | 24.70 | 13 |
| Tortona | 21.53 | 8 |
| Trento | 20.68 | 7 |
| Treviso | 25.27 | 14 |
| Trieste | 27.57 | 15 |
| Udine | 23.96 | 12 |
| Varese | 18.67 | 4 |
| Venezia | 21.90 | 9 |
| Verona | 31.38 | 16 |

Sharing rebounds more evenly than any other team, Pallacanestro Reggiana's rebounding inequality fell below the average of both teams already faced (≈ 24.5%) and teams still to face (≈ 21.7%) ([`06_ineq_reb_focus.csv`](tables_inequality/06_ineq_reb_focus.csv)).

| Team | AVG Rebounding Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 18.78 |
| Teams Faced | 21.66 |
| Teams Yet To Face | 22.47 |
| League Average | 21.63 |

### Team Totals and Efficiency

The chart below jointly analyzes rebounding inequality against the total rebounds collected by each team, along with the respective REB% Off ([`04_ineq_scatter_reb.png`](plots_inequality/04_ineq_scatter_reb.png)).

![Rebounding inequality versus total rebounds, coloured by offensive rebounding percentage](plots_inequality/04_ineq_scatter_reb.png)

At a first glance, it seems that teams with higher rebounding inequality collect less rebounds (and vice versa); indeed Verona (showing the highest rebounding inequality league-wide) records the highest REB% Off (≈ 40.7%). However, this "correlation" looks much less evident than that between scoring inequality and eFG% Off.

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with rebounding inequality lower than or equal to 20% collected ≈ 37.3 rebounds per game, while those with rebounding inequality higher than 20% collected ≈ 36.9. These findings seem to suggest that on average, teams with lower inequality tend to collect slightly more rebounds per game. However, this is not true of every pairing. For instance, Verona collects much more rebounds per game than Pallacanestro Reggiana (Reggio Emilia) despite relying more heavily on its leading rebounders.

More in detail, when taking into account only the eight leading rebounders, ≈ 47% of Reggio Emilia's total rebounds (250) were collected by four players (namely Derek Ogbeide with 47, JT Thor with 36, Luca Severini with 34, and Jaylen Barford with 33), as summarized in the table below ([`07_ineq_reb_min.csv`](tables_inequality/07_ineq_reb_min.csv)).

| Player | REB | CPL | CREB | CPL% | CREB% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Darius Thompson | 26 | 1 | 26 | 12.50 | 8.44 |
| Devon Hall | 31 | 2 | 57 | 25.00 | 18.51 |
| Stefano Tonut | 33 | 3 | 90 | 37.50 | 29.22 |
| Leandro Bolmaro | 34 | 4 | 124 | 50.00 | 40.26 |
| Jason Burnell | 38 | 5 | 162 | 62.50 | 52.60 |
| Giampaolo Ricci | 46 | 6 | 208 | 75.00 | 67.53 |
| Moses Wright | 48 | 7 | 256 | 87.50 | 83.12 |
| Ousmane Diop | 52 | 8 | 308 | 100.0 | 100.0 |

On the opposite side, Mike Tobey and Andrea Loro (94 and 48 rebounds, respectively) collected ≈ 47% of the 301 rebounds collected by Verona’s eight leading rebounders (with Mike Tobey alone collecting 31%), as summarized in the table below ([`08_ineq_reb_max.csv`](tables_inequality/08_ineq_reb_max.csv)). By also including RJ Melendez (which collected 46 rebounds), these three players collected ≈ 62% of those 301 rebounds.

| Player | REB | CPL | CREB | CPL% | CREB% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Lorenzo Ambrosin | 27 | 1 | 27 | 12.50 | 6.99 |
| Federico Zampini | 28 | 2 | 55 | 25.00 | 14.25 |
| Federico Poser | 29 | 3 | 84 | 37.50 | 21.76 |
| Andrew Andrews | 29 | 4 | 113 | 50.00 | 29.27 |
| Jermaine Samuels | 45 | 5 | 158 | 62.50 | 40.93 |
| RJ Melendez | 52 | 6 | 210 | 75.00 | 54.40 |
| Andrea Loro | 70 | 7 | 280 | 87.50 | 72.54 |
| Mike Tobey | 106 | 8 | 386 | 100.0 | 100.0 |

## Assist Inequality

Among each club’s eight leading assistmen, Milano had the most even distribution (Gini Index = 14.8%) and Treviso the least even (Gini Index ≈ 49.6%). Specifically, Milano is the only team with assist inequality lower than 15%, and one out of the two LBA teams with assist inequality lower than 20% (the other being Venezia, with Gini Index = 18%). On the other side, Treviso is one out of the five teams with assist inequality > 40%, the other four being Trieste, BC Roma, Scafati, and Trento (Gini Index ≈ 45.6%, ≈ 42%, ≈ 41.5%, and ≈ 40.9%, respectively) ([`05_ineq_lorenz_ast.png`](plots_inequality/05_ineq_lorenz_ast.png); [`09_ineq_ast.csv`](tables_inequality/09_ineq_ast.csv)).

> **N.B.** Assists are compared among five contributors per team rather than eight because they are sparser than points and/or rebounds.

![Assist Lorenz curves for all 16 teams](plots_inequality/05_ineq_lorenz_ast.png)

| Team | Gini Index (%) | Assist Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 38.34 | 11 |
| Bologna | 25.63 | 6 |
| Cantù | 19.20 | 2 |
| Maxima Roma | 39.27 | 12 |
| Milano | 18.47 | 1 |
| Napoli | 37.17 | 10 |
| Reggio Emilia | 23.03 | 4 |
| Scafati | 45.96 | 14 |
| Tortona | 46.07 | 15 |
| Trento | 33.04 | 9 |
| Treviso | 51.57 | 16 |
| Trieste | 43.00 | 13 |
| Udine | 30.12 | 7 |
| Varese | 24.70 | 5 |
| Venezia | 19.20 | 2 |
| Verona | 31.60 | 8 |

Pallacanestro Reggiana ranks third league-wide (Gini Index ≈ 22.2%), its assist inequality being lower than the average of both the teams it faced so far in the season (Gini Index = 33.9%) and the teams it yet has to face (Gini Index ≈ 34.9%) ([`10_ineq_ast_focus.csv`](tables_inequality/10_ineq_ast_focus.csv)).

| Team | AVG Assist Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 23.03 |
| Teams Faced | 32.41 |
| Teams Yet To Face | 38.14 |
| League Average | 32.90 |

### Team Totals and Efficiency

The chart below jointly analyzes assist inequality against the total assists recorded by each team, along with the respective TO Ratio Off ([`06_ineq_scatter_ast.png`](plots_inequality/06_ineq_scatter_ast.png)).

![Assist inequality versus total assists, coloured by offensive turnover ratio](plots_inequality/06_ineq_scatter_ast.png)

At a first glance, it seems that teams with higher assist inequality record lower TO Ratio values (and vice versa). However, please note this is just a general tendency. As a counter example, Scafati and Trento show the 4th- and 5th-highest assist inequality, respectively (Gini Index ≈ 41.5% and ≈ 40.9%, respectively), yet they record the third-highest and the highest TO Ratio Off values, respectively (TO Ratio Off = 19% and ≈ 21.7%, respectively).

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with assist inequality lower than or equal to 30% averaged ≈ 17.9 rebounds per game, while those with assist inequality higher than 30% averaged ≈ 18.6. These findings seem to suggest that on average, teams with lower inequality tend to record slightly more assists per game. However, this is not true of every pairing. For instance, Treviso collected slightly more assists than Milano despite relying much more heavily on its leading assistmen.

> **N.B.** A value of 30% is used as a threshold (instead of 20%) because, given that assists are sparser than points and/or rebounds, Gini coefficient values are generally higher for the former than the latter.

More in detail, when taking into account only the five leading assistmen, ≈ 48% of Milano's total assists (125) were recorded by Darius Thompson and Devon Hall (both accounting for 30 assists), as summarized in the table below ([`11_ineq_ast_min.csv`](tables_inequality/11_ineq_ast_min.csv)). By also including RJ Cole (which recorded 29 assists), these three players accounted for ≈ 72% of those 125 assists.

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Marko Guduric | 19 | 1 | 19 | 20.00 | 12.10 |
| Leandro Bolmaro | 25 | 2 | 44 | 40.00 | 28.03 |
| Devon Hall | 33 | 3 | 77 | 60.00 | 49.04 |
| R.J. Cole | 39 | 4 | 116 | 80.00 | 73.89 |
| Darius Thompson | 41 | 5 | 157 | 100.0 | 100.0 |

On the opposite side, Alessandro Cappelletti and DeWayne Russel (recording 54 and 51 assists, respectively) accounted for ≈ 64% of the 137 assists recorded by Treviso’s five leading assistmen, as summarized in the table below ([`12_ineq_ast_max.csv`](tables_inequality/12_ineq_ast_max.csv)).

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| JP Macura | 10 | 1 | 10 | 20.00 | 5.24 |
| Chico Carter | 10 | 2 | 20 | 40.00 | 10.47 |
| Brekkott Chapman | 20 | 3 | 40 | 60.00 | 20.94 |
| DeWayne Russell | 75 | 4 | 115 | 80.00 | 60.21 |
| Alessandro Cappelletti | 76 | 5 | 191 | 100.0 | 100.0 |

## Correlations Across Teams

The correlation matrix below ([`07_ineq_corr_matrix.png`](plots_inequality/07_ineq_corr_matrix.png)) reports the strength of linear correlation between selected inequality and performance measures. Scoring inequality (SI) and assist inequality (AI) were positively correlated across the 16 teams (*r* = 0.54). Additionally, total assists seem to be positively correlated with both total points (*r* = 0.86) and eFG% Off (*r* = 0.89). As expected, there are strong positive correlations between total points scored and eFG% Off (*r* = 0.86) and total rebounds and REB% Off (*r* = 0.56), as well as a strong negative correlation between total points scored and TO Ratio Off (*r* = –0.59).

> **N.B.** These correlations describe the nine-round sample. They do not show that concentrating or distributing contributions causes higher production.

![Correlation matrix for selected inequality and performance measures](plots_inequality/07_ineq_corr_matrix.png)
