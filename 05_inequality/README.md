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
- **Correlation:** investigate pairwise linear correlation for scoring, rebounding, and assist inequality, along with the respective team totals and Four Factors.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed` and `team_analyzed_title`.

# Results

## Scoring Inequality

Among each club’s eight leading scorers, Milano is the team with the lowest scoring inequality (Gini Index ≈ 13.3%), and the only team with scoring inequality < 15% along with Tortona (which in turn is, as a side note, the team averaging the 6th-least points scored per game). In contrast, Trento is the team with the highest scoring inequality (Gini Index ≈ 32.3%), and the only team in the league with scoring inequality > 30% ([`01_ineq_lorenz_pts.png`](plots_inequality/01_ineq_lorenz_pts.png); [`01_ineq_pts.csv`](tables_inequality/01_ineq_pts.csv)).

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

Pallacanestro Reggiana ranks 10th with ≈ 21.3%, above the average scoring inequality of teams already faced (≈ 20.8%) and below that of teams yet to face (≈ 23.5%) ([`02_ineq_pts_focus.csv`](tables_inequality/02_ineq_pts_focus.csv)).

| Team | AVG Scoring Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 21.33 |
| Teams Faced | 20.84 |
| Teams Yet To Face | 23.53 |
| League Average | 21.37 |

### Team Totals and Efficiency

The chart below jointly analyzes scoring inequality against the total points scored by each team, along with the respective eFG% Off ([`02_ineq_scatter_pts.png`](plots_inequality/02_ineq_scatter_pts.png)).

![Scoring inequality versus total points, coloured by offensive eFG%](plots_inequality/02_ineq_scatter_pts.png)

As expected, teams scoring the most generally record higher eFG% Off values, and vice versa. Furthermore, it seems that teams showing higher scoring inequality record lower eFG% Off, and vice versa. However, please note this is just a general tendency. As a counter example, Varese shows the 4th-highest scoring inequality (Gini Index ≈ 27.9%), yet it records the third-highest eFG% Off (≈ 56.2%, trailing only BC Roma and Bologna, which record eFG% Off ≈ 57.1% and ≈ 57.3%, respectively). Conversely, Tortona shows the second-lowest scoring inequality (Gini Index ≈ 14%), yet it records the 5th-lowest eFG% Off (≈ 52%).

> **N.B.** Average points scored per game are more commonly taken into account than total points scored, nevertheless I decided to plot the latter (which were used to compute scoring inequality in the first place). As a side note, the resulting scatter plot is visually identical regardless of using total points scored or average points per game. The same reasoning applies to total rebounds and total assists recorded by LBA teams.

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with scoring inequality lower than or equal to 20% averaged ≈ 90.6 points per game, while those with scoring inequality higher than 20% averaged ≈ 86.5. These findings seem to suggest that on average, teams with lower inequality tend to score more points per game. However, this is not true of every pairing. For instance, there are 8 teams averaging more points per game than Milano (i.e., the team recording the lowest scoring inequality in the league).

More in detail, when taking into account only the eight leading scorers, ≈ 46% of Milano's total points (809) were scored by three players (namely R.J. Cole with 142, Moses Wright with 123, and Jason Burnell with 105), as summarized in the table below ([`03_ineq_pts_min.csv`](tables_inequality/03_ineq_pts_min.csv)).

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

On the opposite side, Quincy Olivari and Charles Brown (which scored 232 and 176 points, respectively) supplied ≈ 43% of the 945 points scored by Trento’s eight leading scorers, as summarized in the table below ([`04_ineq_pts_max.csv`](tables_inequality/04_ineq_pts_max.csv)). By also including Isaiah Bigelow (which scored 157 points), these three players scored ≈ 60% of those 945 points.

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

Among each club’s eight leading rebounders, Milano is the team with the lowest rebounding inequality (Gini Index ≈ 14.4%), and the only LBA team with rebounding inequality lower than 15%. On the other side, Verona is by far the team with the highest rebounding inequality (Gini Index ≈ 31.4%), and the only team with rebounding inequality higher than 30%. Along with Trieste and Treviso (Gini Index ≈ 27.6% and ≈ 25.3%, respectively) Verona is the only LBA team with rebounding inequality > 25% ([`03_ineq_lorenz_reb.png`](plots_inequality/03_ineq_lorenz_reb.png); [`05_ineq_reb.csv`](tables_inequality/05_ineq_reb.csv)).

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

Sharing rebounds more evenly than many other teams, Pallacanestro Reggiana's rebounding inequality is ≈ 18.8%, below the average of both opponent groups (≈ 21.7% and ≈ 22.5%, respectively) and the league average (≈ 21.6%) ([`06_ineq_reb_focus.csv`](tables_inequality/06_ineq_reb_focus.csv)).

| Team | AVG Rebounding Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 18.78 |
| Teams Faced | 21.66 |
| Teams Yet To Face | 22.47 |
| League Average | 21.63 |

### Team Totals and Efficiency

The chart below jointly analyzes rebounding inequality against the total rebounds collected by each team, along with the respective REB% Off ([`04_ineq_scatter_reb.png`](plots_inequality/04_ineq_scatter_reb.png)).

![Rebounding inequality versus total rebounds, coloured by offensive rebounding percentage](plots_inequality/04_ineq_scatter_reb.png)

At a first glance, it seems that teams with higher rebounding inequality collect more rebounds and record higher REB% Off values, and vice versa. For instance, Verona (showing the highest rebounding inequality) records the highest REB% Off league-wide (REB% Off ≈ 37.7%). Conversely, Cantù shows the 3rd-lowest rebounding inequality (Gini Index ≈ 17.7%), yet it records the lowest REB% Off in the league (REB% Off = 26.7%). However, this "correlation" looks weaker than that between scoring inequality and eFG% Off.

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with rebounding inequality lower than or equal to 20% collected ≈ 36 rebounds per game, while those with rebounding inequality higher than 20% collected ≈ 38.2. These findings seem to suggest that on average, teams with lower rebounding inequality tend to collect slightly less rebounds per game, in contrast with what suggested previously. However, please note that only six teams show rebounding inequality lower than or equal to 20%, therefore making the latter assumption not robust enough.

When taking into account only the eight leading rebounders, ≈ 47% of Milano's total rebounds (308) were collected by three players (namely Ousmane Diop with 52, Moses Wright with 48, and Giampaolo Ricci with 46), as summarized in the table below ([`07_ineq_reb_min.csv`](tables_inequality/07_ineq_reb_min.csv)).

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

Conversely, Mike Tobey and Andrea Loro (106 and 70 rebounds, respectively) collected ≈ 46% of the 386 rebounds collected by Verona’s eight leading rebounders (with Mike Tobey alone collecting ≈ 27%), as summarized in the table below ([`08_ineq_reb_max.csv`](tables_inequality/08_ineq_reb_max.csv)). By also including RJ Melendez (which collected 52 rebounds), these three players collected ≈ 59% of those 386 rebounds.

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

Among each club’s five leading assistmen, Milano had the most even distribution (Gini Index ≈ 18.5%) and Treviso the least even (Gini Index ≈ 51.6%). Specifically, Milano is one out of the three LBA teams with assist inequality lower than 20% (the other two being Cantù and Venezia, both recording Gini Index = 19.2%). On the other side, Treviso is the only LBA team with assist inequality higher than 50%, and one out of the four teams with assist inequality > 40%, the other three being Tortona, Scafati, and Trieste (Gini Index ≈ 46.1%, ≈ 46%, and 43%, respectively) ([`05_ineq_lorenz_ast.png`](plots_inequality/05_ineq_lorenz_ast.png); [`09_ineq_ast.csv`](tables_inequality/09_ineq_ast.csv)).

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

Pallacanestro Reggiana ranks 4th league-wide (Gini Index ≈ 23%), its assist inequality being lower than the average of both opponent groups (Gini Index ≈ 32.4% and ≈ 38.1%, respectively) and the league average (Gini Index = 32.9%) ([`10_ineq_ast_focus.csv`](tables_inequality/10_ineq_ast_focus.csv)).

| Team | AVG Assist Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 23.03 |
| Teams Faced | 32.41 |
| Teams Yet To Face | 38.14 |
| League Average | 32.90 |

### Team Totals and Efficiency

The chart below jointly analyzes assist inequality against the total assists recorded by each team, along with the respective TO Ratio Off ([`06_ineq_scatter_ast.png`](plots_inequality/06_ineq_scatter_ast.png)).

![Assist inequality versus total assists, coloured by offensive turnover ratio](plots_inequality/06_ineq_scatter_ast.png)

At a first glance, it seems that teams with higher assist inequality record lower TO Ratio values (and vice versa). However, please note this is just a general tendency. As a counter example, Scafati shows the third-highest assist inequality (Gini Index ≈ 46%), yet it records the 5th-highest TO Ratio Off in the league (TO Ratio Off ≈ 18.1%).

### Cumulative Player Contributions for the Lowest- and Highest-Inequality Teams

Teams with assist inequality lower than or equal to 30% averaged basically the same number of assists per game as those with assist inequality higher than 30% (≈ 18.4 and ≈ 18.2, respectively). However, please note that only six teams show assist inequality lower than or equal to 30%, therefore making this assumption not robust enough.

> **N.B.** A value of 30% is used as a threshold (instead of 20%) because, given that assists are sparser than points and/or rebounds, Gini coefficient values are generally higher for the former than the latter.

When taking into account only the five leading assistmen, ≈ 51% of Milano's total assists (157) were recorded by Darius Thompson and R.J. Cole (accounting for 41 and 39 assists, respectively), as summarized in the table below ([`11_ineq_ast_min.csv`](tables_inequality/11_ineq_ast_min.csv)). By also including Devon Hall (which recorded 33 assists), these three players accounted for ≈ 72% of those 157 assists.

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Marko Guduric | 19 | 1 | 19 | 20.00 | 12.10 |
| Leandro Bolmaro | 25 | 2 | 44 | 40.00 | 28.03 |
| Devon Hall | 33 | 3 | 77 | 60.00 | 49.04 |
| R.J. Cole | 39 | 4 | 116 | 80.00 | 73.89 |
| Darius Thompson | 41 | 5 | 157 | 100.0 | 100.0 |

Conversely, Alessandro Cappelletti and DeWayne Russell (recording 76 and 75 assists, respectively) accounted for ≈ 79% of the 191 assists recorded by Treviso’s five leading assistmen (with Cappelletti alone accounting for ≈ 40%), as summarized in the table below ([`12_ineq_ast_max.csv`](tables_inequality/12_ineq_ast_max.csv)).

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| JP Macura | 10 | 1 | 10 | 20.00 | 5.24 |
| Chico Carter | 10 | 2 | 20 | 40.00 | 10.47 |
| Brekkott Chapman | 20 | 3 | 40 | 60.00 | 20.94 |
| DeWayne Russell | 75 | 4 | 115 | 80.00 | 60.21 |
| Alessandro Cappelletti | 76 | 5 | 191 | 100.0 | 100.0 |

## Correlations Across Teams

The correlation matrix below ([`07_ineq_corr_matrix.png`](plots_inequality/07_ineq_corr_matrix.png)) reports the strength of linear correlation between selected inequality and performance measures. As expected, there are strong positive correlations between total points scored and eFG% Off (*r* = 0.86) and total rebounds and REB% Off (*r* = 0.55). There is also a strong positive correlations between total points scored and REB% Off (*r* = 0.58). Additionally, total assists are positively correlated with both total points (*r* = 0.78) and eFG% Off (*r* = 0.78), as well as with REB% Off (*r* = 0.56).

Furthermore, assist inequality (AI) moderately correlates, in a positive way, with rebounding inequality (RI; *r* = 0.44). Similarly, TO Ratio Off moderately correlates, in a negative way, both with total points (*r* = –0.48) and assist inequality (*r* = –0.41), and in a positive way with scoring inequality (SI; *r* = 0.49). However, please note that the correlation index between these variable pairs is below the 0.5 threshold used here.

> **N.B.** These correlations describe the 12-round sample. They do not show that concentrating or distributing contributions causes higher production.

![Correlation matrix for selected inequality and performance measures](plots_inequality/07_ineq_corr_matrix.png)
