# Pace, Ratings, and Four Factors

This analysis uses `BasketballAnalyzeR::fourfactors()` to compare pace, ratings, and the Four Factors across the 16 LBA teams. It then compares Pallacanestro Reggiana with the average profiles of the teams it already faced and those yet to face, as well as the league-wide averages.

## Contents

| File/Directory | Purpose |
|---|---|
| [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff.R) | R script containing the complete analysis |
| [`plots_pace_rtgs_ff/`](plots_pace_rtgs_ff/) | 9 result PNG figures |
| [`tables_pace_rtgs_ff/`](tables_pace_rtgs_ff/) | 8 CSV result tables |

## Dependencies and Input Data

The `01_pace_rtgs_ff.R` requires `BasketballAnalyzeR`, `dplyr`, `gridExtra`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), and [`tbox_lba_full.csv`](../00_data/tables_data/tbox_lba_full.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Pace and Ratings:** estimate Possessions played by each team, and rank LBA teams based on Offensive and Defensive Pace (i.e., possessions per minute); compare Offensive Rating (ORtg, points scored per 100 possessions), Defensive Rating (DRtg, points allowed per 100 possessions), and Net rating (NRtg = ORtg − DRtg).
- **Four Factors:** rank LBA teams based on Effective Field Goal Percentage (eFG%), Turnover per possession (TO Ratio), Rebounding percentages (REB%), and Free Throw Rate (FT Rate) on both offensive and defensive sides; Four Factors bar charts show how far each team is from the league average for that factor; Four Factors (as well as pace and ratings) are computed according to Kubatko et al., 2007 (*A starting point for analyzing basketball statistics*).
- **Focus on Pallacanestro Reggiana:** compare Reggio Emilia with the mean of each opponent group and the league-wide average; in the focus plots, red identifies Pallacanestro Reggiana, black marks teams already faced, and grey marks teams yet to face.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ The team and opponent summaries use the same team order. If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, and the selected-team colour mapping.

# Results

## Pace

The results of the Pace analysis are visualized in the scatter plot ([`01_pace.png`](plots_pace_rtgs_ff/01_pace.png)) and summarized in the table below ([`01_lba_pace.csv`](tables_pace_rtgs_ff/01_lba_pace.csv)). Teams were ranked based on decreasing `PACE Off` and increasing `PACE Def` values, respectively.

![Offensive Vs. Defensive Pace](plots_pace_rtgs_ff/01_pace.png)

| Team | PACE Off | PACE Off Ranking | PACE Def | PACE Def Ranking |
| --- | ---: | ---: | ---: | ---: |
| BC Roma | 1.985 | 1 | 1.981 | 16 |
| Bologna | 1.945 | 6 | 1.959 | 11 |
| Cantù | 1.882 | 14 | 1.889 | 4 |
| Maxima Roma | 1.931 | 9 | 1.961 | 12 |
| Milano | 1.873 | 15 | 1.882 | 3 |
| Napoli | 1.936 | 8 | 1.913 | 6 |
| Reggio Emilia | 1.936 | 7 | 1.924 | 8 |
| Scafati | 1.930 | 10 | 1.915 | 7 |
| Tortona | 1.849 | 16 | 1.848 | 1 |
| Trento | 1.949 | 5 | 1.969 | 14 |
| Treviso | 1.965 | 3 | 1.976 | 15 |
| Trieste | 1.961 | 4 | 1.965 | 13 |
| Udine | 1.882 | 13 | 1.866 | 2 |
| Varese | 1.980 | 2 | 1.958 | 10 |
| Venezia | 1.902 | 12 | 1.897 | 5 |
| Verona | 1.925 | 11 | 1.928 | 9 |

The fastest-paced team is BC Roma (PACE Off = 2), which also holds the highest PACE Def value (≈ 2). Most notably, BC Roma seems to play at a much faster Pace than any other LBA team, given that the second fastest-paced team is Varese, playing ≈ 0.04 per-minute possessions less than BC Roma (PACE Off ≈ 1.96, PACE Def ≈ 1.93).

The slowest-paced team is Tortona (PACE Off ≈ 1.83 i.e., playing ≈ 0.18 per-minute possessions less than BC Roma), which also holds the lowest PACE Def value (≈ 1.83). Specifically, Tortona seems to play at a much slower Pace than any other LBA team, given that the second slowest-paced team is Udine, playing ≈ 0.02 per-minute possessions more than Tortona (PACE Off ≈ 1.85, PACE Def ≈ 1.83).

Milano and Cantù (the third and fourth slowest-paced teams, respectively) also seem to play at a considerably slower Pace than other LBA teams (PACE Off ≈ 1.87).

Last, Pallacanestro Reggiana ranks 3rd on PACE Off (≈ 1.94) and 10th on PACE Def (1.93), and on average, it seems to play at a faster PACE compared to both the teams it already faced and those yet to face, as summarized in the table below ([`05_team_pace.csv`](tables_pace_rtgs_ff/05_team_pace.csv)).

| Team | PACE Off | PACE Def |
| --- | ---: | ---: |
| Pallacanestro Reggiana | 1.936 | 1.924 |
| Teams Faced | 1.925 | 1.929 |
| Teams Yet To Face | 1.932 | 1.921 |
| League Average | 1.927 | 1.927 |


## Offensive, Defensive, and Net Ratings

The results of the Ratings analysis are visualized in the scatter plots ([`02_rtgs.png`](plots_pace_rtgs_ff/02_rtgs.png), [`03_nrtg.png`](plots_pace_rtgs_ff/03_nrtg.png)) and summarized in the table below ([`02_lba_rtgs.csv`](tables_pace_rtgs_ff/02_lba_rtgs.csv)). Teams were ranked based on decreasing values of Offensive Rating (`ORtg`) and Net Rating (`NRtg`), and increasing values of Defensive Rating (`DRtg`).

![Offensive versus defensive rating](plots_pace_rtgs_ff/02_rtgs.png)

![Net rating by team](plots_pace_rtgs_ff/03_nrtg.png)

| Team | ORtg | ORtg Ranking | DRtg | DRtg Ranking | NRtg | NRtg Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 118.84 | 2 | 121.37 | 16 | -2.53 | 12 |
| Bologna | 124.80 | 1 | 107.67 | 4 | 17.13 | 1 |
| Cantù | 103.01 | 16 | 117.42 | 14 | -14.41 | 16 |
| Maxima Roma | 117.07 | 4 | 113.78 | 8 | 3.29 | 5 |
| Milano | 116.48 | 6 | 105.51 | 1 | 10.97 | 2 |
| Napoli | 117.06 | 5 | 113.59 | 6 | 3.47 | 4 |
| Reggio Emilia | 105.54 | 15 | 113.67 | 7 | -8.13 | 14 |
| Scafati | 106.82 | 13 | 116.73 | 12 | -9.91 | 15 |
| Tortona | 113.34 | 11 | 119.35 | 15 | -6.01 | 13 |
| Trento | 108.92 | 12 | 110.26 | 5 | -1.34 | 10 |
| Treviso | 115.40 | 8 | 114.34 | 9 | 1.06 | 7 |
| Trieste | 117.34 | 3 | 115.83 | 11 | 1.51 | 6 |
| Udine | 106.36 | 14 | 107.38 | 2 | -1.02 | 9 |
| Varese | 114.86 | 9 | 107.44 | 3 | 7.42 | 3 |
| Venezia | 113.81 | 10 | 114.34 | 9 | -0.53 | 8 |
| Verona | 115.79 | 7 | 117.23 | 13 | -1.44 | 11 |

Generally speaking, best performing teams have high Offensive Rating and relatively low Defensive Rating values (i.e., high Net Rating values), therefore locating in the bottom-right quadrant of the Offensive vs. Defensive Ratings scatter plot.

More in detail, Bologna has by far the best Net Rating among all LBA teams, outscoring its opponents by ≈ 15 points over 100 possessions. Additionally, it has the highest Offensive Rating league-wide (averaging ≈ 125 points over 100 possessions) despite being only the 7th fastest-paced team (PACE Off ≈ 1.93), suggesting a good offensive efficiency. Furthermore, Bologna has the 5th-best Defensive Rating in the league, conceding ≈ 110 points over 100 possessions to its opponents.

Similarly, Milano (the second-best-performing team in terms of Net Rating, outscoring its opponents by ≈ 10 points over 100 possessions) has the 5th-highest Offensive Rating (averaging ≈ 117 points over 100 possessions) despite being the third slowest-paced team. Notably, Milano has the best Defensive Rating league-wide, conceding ≈ 108 points over 100 possessions to its opponents.

The same goes for Napoli (the 5th-best-performing team in terms of Net Rating, outscoring its opponents by ≈ 4 points over 100 possessions), having the third-highest Offensive Rating (averaging ≈ 121 points over 100 possessions) despite being the 5th slowest-paced team (PACE Off ≈ 1.91). Most notably, Napoli has the 4th worst Defensive Rating among all LBA teams, conceding ≈ 117 points over 100 possessions to its opponents.

Besides Bologna and Milano, there seems to be a "cluster" of five other teams whose Net Rating values are much higher than all other LBA teams: Maxima Roma (NRtg = 7.4), Trieste (NRtg ≈ 5.7), Napoli (NRtg ≈ 4), Varese (NRtg ≈ 4) and Treviso (NRtg ≈ 2.3).

A peculiar case is provided by BC Roma (ranking 8th in terms of Net Rating league-wide), which is both the second-best-performing team in terms of Offensive Rating (averaging ≈ 123 points over 100 possessions) and the worst team in terms of Defensive Rating (conceding ≈ 124 points over 100 possessions).

On the other side of the Net Rating spectrum, Scafati and Cantù are by far the worst performing teams in terms of Net Rating values league-wide, being outscored by their opponents by an average of –9.9 and –17.9 points over 100 possessions, respectively. These two teams also have the third-worst and the worst Offensive Ratings, averaging ≈ 107 and ≈ 101 points over 100 possessions, respectively.

Interestingly, Trento has the second-worst Offensive Rating (averaging ≈ 107 points over 100 possessions), yet it has the second best Defensive Rating (conceding 108 points over 100 possessions), ranking 10th in terms of Net Rating (NRtg ≈ –1.8).

Last but not least, Pallacanestro Reggiana ranks 13th in both Offensive Rating (ORtg ≈ 107) and Net Rating (NRtg ≈ −4.2), and 7th in Defensive Rating (DRtg ≈ 111). Being the third fastest-paced team, these data seems to suggest that the team is playing quickly on offence without scoring efficiently per possession. Generally speaking, all Pallacanestro Reggiana Ratings are lower than the respective average values of both the teams it faced and those yet to face, as summarized in the table below ([`06_team_rtgs.csv`](tables_pace_rtgs_ff/06_team_rtgs.csv)).

| Team | ORtg | DRtg | NRtg |
| --- | ---: | ---: | ---: |
| Pallacanestro Reggiana | 105.54 | 113.67 | -8.13 |
| Teams Faced | 114.82 | 113.06 | 1.76 |
| Teams Yet To Face | 110.67 | 115.16 | -4.49 |
| League Average | 113.47 | 113.49 | -0.03 |


## Offensive Four Factors

The results of the Offensive Four Factors analysis are visualized in the bar charts ([`08_off.png`](plots_pace_rtgs_ff/08_off.png)) and summarized in the table below ([`03_lba_off.csv`](tables_pace_rtgs_ff/03_lba_off.csv)). Teams were ranked based on decreasing values of Effective Field Goal Percentage (`eFG% Off`), Rebounding Percentage (`REB% Off`), and Free Throw Rate (`FT Rate Off`), and increasing values of Turnovers per Possession (`TO Ratio Off`).

![Offensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/08_off.png)

| Team | eFG% Off | eFG% Off Ranking | eFG% Off Diff | TO Ratio Off | TO Ratio Off Ranking | TO Ratio Off Diff | REB% Off | REB% Off Ranking | REB% Off Diff | FT Rate Off | FT Rate Off Ranking | FT Rate Off Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 57.07 | 2 | 3.70 | 16.41 | 7 | -0.59 | 31.26 | 10 | -1.09 | 22.87 | 14 | -3.30 |
| Bologna | 57.28 | 1 | 3.91 | 15.16 | 3 | -1.84 | 36.75 | 2 | 4.40 | 24.73 | 11 | -1.44 |
| Cantù | 50.80 | 14 | -2.57 | 18.43 | 13 | 1.43 | 26.70 | 16 | -5.65 | 24.40 | 12 | -1.77 |
| Maxima Roma | 53.52 | 7 | 0.15 | 15.32 | 4 | -1.68 | 31.54 | 9 | -0.81 | 31.88 | 1 | 5.71 |
| Milano | 54.52 | 5 | 1.15 | 17.18 | 8 | 0.18 | 32.31 | 8 | -0.04 | 29.62 | 3 | 3.45 |
| Napoli | 55.63 | 4 | 2.26 | 17.75 | 11 | 0.75 | 34.29 | 4 | 1.94 | 27.88 | 5 | 1.71 |
| Reggio Emilia | 49.88 | 16 | -3.49 | 17.21 | 9 | 0.21 | 30.86 | 13 | -1.49 | 20.32 | 15 | -5.85 |
| Scafati | 51.58 | 13 | -1.79 | 18.05 | 12 | 1.05 | 31.17 | 12 | -1.18 | 23.42 | 13 | -2.75 |
| Tortona | 51.98 | 12 | -1.39 | 14.57 | 2 | -2.43 | 29.78 | 15 | -2.57 | 27.04 | 7 | 0.87 |
| Trento | 52.60 | 10 | -0.77 | 20.20 | 16 | 3.20 | 32.35 | 7 | 0.00 | 27.31 | 6 | 1.14 |
| Treviso | 52.49 | 11 | -0.88 | 15.37 | 5 | -1.63 | 34.05 | 5 | 1.70 | 29.85 | 2 | 3.68 |
| Trieste | 52.85 | 9 | -0.52 | 14.09 | 1 | -2.91 | 31.26 | 10 | -1.09 | 29.42 | 4 | 3.25 |
| Udine | 50.25 | 15 | -3.12 | 18.62 | 14 | 1.62 | 32.84 | 6 | 0.49 | 20.12 | 16 | -6.05 |
| Varese | 56.22 | 3 | 2.85 | 19.68 | 15 | 2.68 | 34.32 | 3 | 1.97 | 26.13 | 10 | -0.04 |
| Venezia | 53.11 | 8 | -0.26 | 16.26 | 6 | -0.74 | 30.43 | 14 | -1.92 | 26.87 | 9 | 0.70 |
| Verona | 54.17 | 6 | 0.80 | 17.64 | 10 | 0.64 | 37.67 | 1 | 5.32 | 26.93 | 8 | 0.76 |

In terms of eFG% Off, the three best teams are BC Roma, Napoli, and Bologna (having eFG% Off values of 59.1%, ≈ 58.5%, and ≈ 56.9%, respectively). This occurrence is consistent with Offensive Rating values, based on which these three teams are the best performing teams. Plus, being Napoli among the slowest-paced teams, its high Offensive Rating and eFG% Off values seem to confirm its good offensive efficiency. Overall, teams having high Offensive Rating values tend to rank high in eFG% Off values as well, with the most prominent exceptions being Varese (10th in ORtg, 4th in eFG% Off) and Scafati (14th in ORtg, 10th in eFG% Off).

In terms of TO Ratio Off, Tortona is the best performing team (TO Ratio Off ≈ 14, ≈ 3 points lower than the league-wide average TO Ratio Off). On the other side, Trento is the only team with TO Ratio Off > 20 (TO Ratio Off ≈ 21.8, ≈ 4.8 points higher than the league-wide average TO Ratio Off).

As for REB% Off, Verona is by far the best performing team in the league, with REB% Off ≈ 40.7% (≈ 7.7 points higher than the league-wide average REB% Off, and ≈ 4.8 points higher than Treviso, the second best performing team with REB% Off = 35.9%). On the other side, Tortona and Cantù are the only teams with REB% Off < 30%, with REB% Off ≈ 29.4% and ≈ 26.7%, respectively (≈ –3.6 and –6.3 points lower than the league-wide average REB% Off, respectively).

Last, Trieste is the best performing team in terms of FT Rate Off (≈ 31.3, ≈ 4.9 points higher than the league-wide average FT Rate Off, and the only team with FT Rate Off > 30). On the other side, BC Roma has the lowest FT Rate Off (≈ 21.6, ≈ 4.8 points lower than the league-wide average).

As for Pallacanestro Reggiana, it ranks:
- 14th in eFG% Off (≈ 50.9%, ≈ 2.6 points lower than the league-wide average);
- 10th in TO Ratio Off (≈ 17.6, ≈ 0.7 points higher than the league-wide average);
- 13th in REB% Off (≈ 30.7%, ≈ 2.3 points lower than the league-wide average);
- 14th in FT Rate Off (≈ 22.8, ≈ 3.6 points lower than the league-wide average).

Generally speaking, all Pallacanestro Reggiana Offensive Four Factor values are lower than the respective average values of both the teams it already faced and those yet to face (apart from TO Ratio Off), as summarized in the table below ([`07_team_off.csv`](tables_pace_rtgs_ff/07_team_off.csv)).

| Team | eFG% Off | TO Ratio Off | REB% Off | FT Rate Off |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 49.88 | 17.21 | 30.86 | 20.32 |
| Teams Faced | 53.76 | 16.80 | 32.62 | 27.67 |
| Teams Yet To Face | 52.97 | 17.69 | 31.76 | 22.14 |
| League Average | 53.37 | 17.00 | 32.35 | 26.17 |


## Defensive Four Factors

The results of the Defensive Four Factors analysis are visualized in the bar charts ([`09_dff.png`](plots_pace_rtgs_ff/09_dff.png)) and summarized in the table below ([`04_lba_dff.csv`](tables_pace_rtgs_ff/04_lba_dff.csv)). Teams were ranked based on increasing values of Effective Field Goal Percentage (`eFG% Def`) and Free Throw Rate (`FT Rate Def`), and decreasing values of Turnovers per Possession (`TO Ratio Def`) and Rebounding Percentage (`REB% Def`).

![Defensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/09_dff.png)

| Team | eFG% Def | eFG% Def Ranking | eFG% Def Diff | TO Ratio Def | TO Ratio Def Ranking | TO Ratio Def Diff | REB% Def | REB% Def Ranking | REB% Def Diff | FT Rate Def | FT Rate Def Ranking | FT Rate Def Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 56.45 | 15 | 3.08 | 15.51 | 13 | -1.48 | 67.54 | 9 | -0.18 | 28.95 | 13 | 2.59 |
| Bologna | 50.86 | 3 | -2.51 | 18.31 | 5 | 1.32 | 68.21 | 8 | 0.49 | 24.41 | 6 | -1.95 |
| Cantù | 55.35 | 13 | 1.98 | 13.39 | 15 | -3.60 | 70.32 | 4 | 2.60 | 20.10 | 2 | -6.26 |
| Maxima Roma | 52.80 | 7 | -0.57 | 16.04 | 11 | -0.95 | 67.41 | 10 | -0.31 | 24.70 | 7 | -1.66 |
| Milano | 48.57 | 1 | -4.80 | 19.39 | 3 | 2.40 | 65.58 | 14 | -2.14 | 28.26 | 12 | 1.90 |
| Napoli | 53.74 | 10 | 0.37 | 19.93 | 2 | 2.94 | 68.46 | 6 | 0.74 | 39.83 | 16 | 13.47 |
| Reggio Emilia | 53.13 | 9 | -0.24 | 18.94 | 4 | 1.95 | 65.57 | 15 | -2.15 | 33.56 | 15 | 7.20 |
| Scafati | 58.61 | 16 | 5.24 | 17.55 | 7 | 0.56 | 70.70 | 2 | 2.98 | 18.97 | 1 | -7.39 |
| Tortona | 54.71 | 12 | 1.34 | 13.14 | 16 | -3.85 | 68.22 | 7 | 0.50 | 22.74 | 5 | -3.62 |
| Trento | 50.12 | 2 | -3.25 | 16.93 | 8 | -0.06 | 66.06 | 12 | -1.66 | 26.52 | 9 | 0.16 |
| Treviso | 52.68 | 6 | -0.69 | 16.73 | 9 | -0.26 | 62.47 | 16 | -5.25 | 21.00 | 3 | -5.36 |
| Trieste | 54.47 | 11 | 1.10 | 16.47 | 10 | -0.52 | 66.45 | 11 | -1.27 | 22.65 | 4 | -3.71 |
| Udine | 51.27 | 4 | -2.10 | 17.68 | 6 | 0.69 | 71.11 | 1 | 3.39 | 27.07 | 11 | 0.71 |
| Varese | 52.87 | 8 | -0.50 | 21.91 | 1 | 4.92 | 65.96 | 13 | -1.76 | 30.27 | 14 | 3.91 |
| Venezia | 52.57 | 5 | -0.80 | 14.02 | 14 | -2.97 | 70.54 | 3 | 2.82 | 26.53 | 10 | 0.17 |
| Verona | 55.77 | 14 | 2.40 | 15.88 | 12 | -1.11 | 68.91 | 5 | 1.19 | 26.14 | 8 | -0.22 |

Trento and Milano are the two best teams in terms of eFG% Def (having eFG% Def = 49.3% and ≈ 49.4%, respectively), and the only teams with eFG% Def < 50% league-wide.

As for TO Ratio Def, Varese is the best performing team (TO Ratio Def = 20.9, ≈ 4 points higher than the league-wide average), and the only team with TO Ratio Def > 20 league-wide. On the other side, Tortona and Cantù have by far the second-lowest and the lowest TO Ratio Def values (= 12.9 and ≈ 12.5, respectively, 4 and 4.4 points lower than the league-wide average).

Scafati and Udine are by far the best teams in terms of REB% Def (having REB% Def ≈ 71.9% and ≈ 71.1%, respectively, ≈ 4.8% and ≈ 4% higher than the league-wide average), and the only two teams in the league with REB% Def > 70%. In contrast, Treviso has the lowest REB% Def (61.6%, ≈ 5.5% lower than the league-wide average).

Last, Scafati and Cantù are (by far) the best performing teams in terms of FT Rate Def, (≈ 18.4 and ≈ 18.5, respectively, ≈ 8.2 and ≈ 8.1 points lower than the league-wide average), and the only teams with FT Rate Def < 20. On the other side, Napoli has by a great deal the highest FT Rate Def, with an astonishing ≈ 43.7 (≈ 17 points higher than the league-wide average), and the only team with FT Rate Def > 40. Besides Napoli, Reggio Emilia and BC Roma are the only teams with FT Rate Def > 30 (≈ 33.6 and ≈ 30.3, respectively, ≈ 7 and 3.7 points higher than the league-wide average).

As for Pallacanestro Reggiana, it ranks:
- 7th in eFG% Def (≈ 52.4%, ≈ 1.1 points lower than the league-wide average);
- 3rd in TO Ratio Def (≈ 19.6, ≈ 2.7 points higher than the league-wide average);
- 10th in REB% Def (≈ 66.1%, ≈ 1 point lower than the league-wide average);
- 15th in FT Rate Def (≈ 33.6, ≈ 7 points higher than the league-wide average).

Generally speaking ([`08_team_dff.csv`](tables_pace_rtgs_ff/08_team_dff.csv)), Pallacanestro Reggiana eFG% Def and REB% Def are lower than the respective average values of both the teams it already faced and those yet to face, and vice versa for its TO Ratio Def and FT Rate Def.

| Team | eFG% Def | TO Ratio Def | REB% Def | FT Rate Def |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 53.13 | 18.94 | 65.57 | 33.56 |
| Teams Faced | 52.88 | 16.84 | 67.38 | 26.10 |
| Teams Yet To Face | 55.44 | 16.91 | 69.78 | 25.00 |
| League Average | 53.37 | 16.99 | 67.72 | 26.36 |
