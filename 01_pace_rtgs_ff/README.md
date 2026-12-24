# Pace, Ratings, and Four Factors

This analysis uses `BasketballAnalyzeR::fourfactors()` to compare pace, ratings, and the Four Factors across the 16 LBA teams. It then compares Pallacanestro Reggiana with the average profiles of the teams it already faced and those yet to face.

## Contents

| File/Directory | Purpose |
|---|---|
| [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff.R) | R script containing the complete analysis |
| [`plots_pace_rtgs_ff/`](plots_pace_rtgs_ff/) | 10 result PNG figures |
| [`tables_pace_rtgs_ff/`](tables_pace_rtgs_ff/) | 8 CSV result tables |

## Dependencies and Input Data

[`01_pace_rtgs_ff.R`](01_pace_rtgs_ff.R) requires `BasketballAnalyzeR`, `dplyr`, `gridExtra`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tbox_lba.csv) and [`obox_lba.csv`](../00_data/obox_lba.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Pace and Ratings:** estimate Possessions played by each team, and rank LBA teams based on Offensive and Defensive Pace (i.e., possessions per minute); compare Offensive Rating (ORtg, points scored per 100 possessions), Defensive Rating (DRtg, points allowed per 100 possessions), and Net rating (NRtg = ORtg − DRtg).
- **Four Factors:** rank LBA teams based on Effective Field Goal Percentage (eFG%), Turnover per possession (TO Ratio), Rebounding percentages (REB%), and Free Throw Rate (FT Rate) on both offensive and defensive sides; Four Factors bar charts show how far each team is from the league average for that factor; Four Factors (as well as pace and ratings) are computed according to Kubatko et al., 2007 (*A starting point for analyzing basketball statistics*).
- **Focus on Pallacanestro Reggiana:** compare Reggio Emilia with the mean of each opponent group; in the focus plots, red identifies Pallacanestro Reggiana, black marks teams already faced, and grey marks teams yet to face.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ The team and opponent summaries use the same team order. If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, the `teams_faced` vector, and the selected-team colour mapping. Please note that in the `teams_faced` vector, teams must be listed based on the order they were faced by the analyzed team according to the official LBA schedule.

# Results

## Pace

The results of the Pace analysis are visualized in the scatter plot ([`04_pace.png`](plots_pace_rtgs_ff/04_pace.png)) and summarized in the table below ([`01_lba_pace.csv`](tables_pace_rtgs_ff/01_lba_pace.csv)). Teams were ranked based on decreasing `PACE Off` and increasing `PACE Def` values, respectively.

![Offensive versus Defensive Pace](plots_pace_rtgs_ff/04_pace.png)

| Team | PACE Off | PACE Off Ranking | PACE Def | PACE Def Ranking |
| --- | ---: | ---: | ---: | ---: |
| BC Roma | 2.000 | 1 | 1.996 | 16 |
| Bologna | 1.927 | 7 | 1.952 | 13 |
| Cantù | 1.874 | 13 | 1.883 | 4 |
| Maxima Roma | 1.912 | 10 | 1.937 | 11 |
| Milano | 1.865 | 14 | 1.863 | 3 |
| Napoli | 1.907 | 12 | 1.884 | 5 |
| Reggio Emilia | 1.943 | 3 | 1.930 | 10 |
| Scafati | 1.915 | 9 | 1.912 | 7 |
| Tortona | 1.825 | 16 | 1.826 | 1 |
| Trento | 1.930 | 6 | 1.952 | 14 |
| Treviso | 1.938 | 5 | 1.957 | 15 |
| Trieste | 1.942 | 4 | 1.951 | 12 |
| Udine | 1.852 | 15 | 1.833 | 2 |
| Varese | 1.959 | 2 | 1.927 | 9 |
| Venezia | 1.910 | 11 | 1.899 | 6 |
| Verona | 1.917 | 8 | 1.914 | 8 |

The fastest-paced team is BC Roma (PACE Off = 2), which also holds the highest PACE Def value (≈ 2). Most notably, BC Roma seems to play at a much faster Pace than any other LBA team, given that the second fastest-paced team is Varese, playing ≈ 0.04 per-minute possessions less than BC Roma (PACE Off ≈ 1.96, PACE Def ≈ 1.93).

The slowest-paced team is Tortona (PACE Off ≈ 1.83 i.e., playing ≈ 0.18 per-minute possessions less than BC Roma), which also holds the lowest PACE Def value (≈ 1.83). Specifically, Tortona seems to play at a much slower Pace than any other LBA team, given that the second slowest-paced team is Udine, playing ≈ 0.02 per-minute possessions more than Tortona (PACE Off ≈ 1.85, PACE Def ≈ 1.83).

Milano and Cantù (the third and fourth slowest-paced teams, respectively) also seem to play at a considerably slower Pace than other LBA teams (PACE Off ≈ 1.87).

Last, Pallacanestro Reggiana ranks 3rd on PACE Off (≈ 1.94) and 10th on PACE Def (1.93), and on average, it seems to play at a faster PACE compared to both the teams it already faced and those yet to face, as summarized in the table below ([`05_team_pace.csv`](tables_pace_rtgs_ff/05_team_pace.csv)).

| Team | PACE Off | PACE Def |
| --- | ---: | ---: |
| Pallacanestro Reggiana | 1.943 | 1.930 |
| Teams Faced | 1.911 | 1.910 |
| Teams Yet To Face | 1.912 | 1.915 |


## Offensive, Defensive, and Net Ratings

The results of the Ratings analysis are visualized in the scatter plots ([`05_rtgs.png`](plots_pace_rtgs_ff/05_rtgs.png), [`06_nrtg.png`](plots_pace_rtgs_ff/06_nrtg.png)) and summarized in the table below ([`02_lba_rtgs.csv`](tables_pace_rtgs_ff/02_lba_rtgs.csv)). Teams were ranked based on decreasing values of Offensive Rating (`ORtg`) and Net Rating (`NRtg`), and increasing values of Defensive Rating (`DRtg`).

![Offensive versus defensive rating](plots_pace_rtgs_ff/05_rtgs.png)

![Net rating by team](plots_pace_rtgs_ff/06_nrtg.png)

| Team | ORtg | ORtg Ranking | DRtg | DRtg Ranking | NRtg | NRtg Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 123.13 | 2 | 123.69 | 16 | -0.56 | 8 |
| Bologna | 125.09 | 1 | 110.45 | 5 | 14.64 | 1 |
| Cantù | 100.51 | 16 | 118.41 | 14 | -17.90 | 16 |
| Maxima Roma | 117.11 | 6 | 109.71 | 4 | 7.40 | 3 |
| Milano | 117.40 | 5 | 107.63 | 1 | 9.77 | 2 |
| Napoli | 121.22 | 3 | 117.24 | 12 | 3.98 | 5 |
| Reggio Emilia | 107.24 | 13 | 111.40 | 7 | -4.16 | 13 |
| Scafati | 106.63 | 14 | 116.53 | 11 | -9.90 | 15 |
| Tortona | 116.32 | 8 | 121.38 | 15 | -5.06 | 14 |
| Trento | 106.22 | 15 | 108.00 | 2 | -1.78 | 10 |
| Treviso | 115.53 | 9 | 113.27 | 8 | 2.26 | 7 |
| Trieste | 120.01 | 4 | 114.34 | 9 | 5.67 | 4 |
| Udine | 107.72 | 12 | 110.93 | 6 | -3.21 | 11 |
| Varese | 113.17 | 10 | 109.20 | 3 | 3.97 | 6 |
| Venezia | 111.01 | 11 | 114.99 | 10 | -3.98 | 12 |
| Verona | 116.63 | 7 | 118.29 | 13 | -1.66 | 9 |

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
| Pallacanestro Reggiana | 107.24 | 111.40 | -4.16 |
| Teams Faced | 113.40 | 115.01 | -1.61 |
| Teams Yet To Face | 116.18 | 113.16 | 3.02 |


## Offensive Four Factors

The results of the Offensive Four Factors analysis are visualized in the bar charts ([`02_off.png`](plots_pace_rtgs_ff/02_off.png)) and summarized in the table below ([`03_lba_off.csv`](tables_pace_rtgs_ff/03_lba_off.csv)). Teams were ranked based on decreasing values of Effective Field Goal Percentage (`eFG% Off`), Rebounding Percentage (`REB% Off`), and Free Throw Rate (`FT Rate Off`), and increasing values of Turnovers per Possession (`TO Ratio Off`).

![Offensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/02_off.png)

| Team | eFG% Off | eFG% Off Ranking | eFG% Off Diff | TO Ratio Off | TO Ratio Off Ranking | TO Ratio Off Diff | REB% Off | REB% Off Ranking | REB% Off Diff | FT Rate Off | FT Rate Off Ranking | FT Rate Off Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 59.10 | 1 | 5.63 | 15.48 | 6 | -1.44 | 31.97 | 10 | -0.96 | 21.62 | 16 | -4.77 |
| Bologna | 56.87 | 3 | 3.40 | 14.22 | 2 | -2.70 | 35.65 | 3 | 2.72 | 26.84 | 8 | 0.45 |
| Cantù | 49.20 | 16 | -4.27 | 18.46 | 13 | 1.54 | 26.63 | 16 | -6.30 | 25.40 | 11 | -0.99 |
| Maxima Roma | 53.72 | 8 | 0.25 | 14.82 | 4 | -2.10 | 31.02 | 12 | -1.91 | 28.72 | 5 | 2.33 |
| Milano | 54.15 | 6 | 0.68 | 16.46 | 7 | -0.46 | 33.33 | 8 | 0.40 | 29.71 | 3 | 3.32 |
| Napoli | 58.45 | 2 | 4.98 | 17.05 | 9 | 0.13 | 33.77 | 6 | 0.84 | 25.09 | 12 | -1.30 |
| Reggio Emilia | 50.91 | 14 | -2.56 | 17.59 | 10 | 0.67 | 30.66 | 13 | -2.27 | 22.76 | 14 | -3.63 |
| Scafati | 53.18 | 10 | -0.29 | 19.00 | 14 | 2.08 | 30.60 | 14 | -2.33 | 23.50 | 13 | -2.89 |
| Tortona | 53.33 | 9 | -0.14 | 13.96 | 1 | -2.96 | 29.38 | 15 | -3.55 | 29.30 | 4 | 2.91 |
| Trento | 51.41 | 13 | -2.06 | 21.73 | 16 | 4.81 | 33.63 | 7 | 0.70 | 27.34 | 6 | 0.95 |
| Treviso | 51.54 | 11 | -1.93 | 14.99 | 5 | -1.93 | 35.90 | 2 | 2.97 | 29.76 | 2 | 3.37 |
| Trieste | 54.16 | 5 | 0.69 | 14.73 | 3 | -2.19 | 32.66 | 9 | -0.27 | 31.28 | 1 | 4.89 |
| Udine | 49.25 | 15 | -4.22 | 17.61 | 11 | 0.69 | 34.37 | 5 | 1.44 | 22.02 | 15 | -4.37 |
| Varese | 54.81 | 4 | 1.34 | 19.58 | 15 | 2.66 | 34.93 | 4 | 2.00 | 27.03 | 7 | 0.64 |
| Venezia | 51.50 | 12 | -1.97 | 16.92 | 8 | 0.00 | 31.67 | 11 | -1.26 | 25.79 | 10 | -0.60 |
| Verona | 53.91 | 7 | 0.44 | 18.11 | 12 | 1.19 | 40.67 | 1 | 7.74 | 26.12 | 9 | -0.27 |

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
| Pallacanestro Reggiana | 50.91 | 17.59 | 30.66 | 22.76 |
| Teams Faced | 53.15 | 17.28 | 33.25 | 27.46 |
| Teams Yet To Face | 54.38 | 16.26 | 32.82 | 25.40 |


## Defensive Four Factors

The results of the Defensive Four Factors analysis are visualized in the bar charts ([`03_dff.png`](plots_pace_rtgs_ff/03_dff.png)) and summarized in the table below ([`04_lba_dff.csv`](tables_pace_rtgs_ff/04_lba_dff.csv)). Teams were ranked based on increasing values of Effective Field Goal Percentage (`eFG% Def`) and Free Throw Rate (`FT Rate Def`), and decreasing values of Turnovers per Possession (`TO Ratio Def`) and Rebounding Percentage (`REB% Def`).

![Defensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/03_dff.png)

| Team | eFG% Def | eFG% Def Ranking | eFG% Def Diff | TO Ratio Def | TO Ratio Def Ranking | TO Ratio Def Diff | REB% Def | REB% Def Ranking | REB% Def Diff | FT Rate Def | FT Rate Def Ranking | FT Rate Def Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 57.50 | 15 | 3.99 | 15.38 | 13 | -1.54 | 66.86 | 9 | -0.27 | 30.32 | 14 | 3.70 |
| Bologna | 51.54 | 4 | -1.97 | 17.26 | 8 | 0.34 | 67.80 | 6 | 0.67 | 24.68 | 6 | -1.94 |
| Cantù | 55.41 | 12 | 1.90 | 12.49 | 16 | -4.43 | 69.97 | 3 | 2.84 | 18.50 | 2 | -8.12 |
| Maxima Roma | 50.33 | 3 | -3.18 | 16.92 | 9 | 0.00 | 67.37 | 8 | 0.24 | 27.26 | 9 | 0.64 |
| Milano | 49.39 | 2 | -4.12 | 19.26 | 4 | 2.34 | 64.55 | 14 | -2.58 | 28.75 | 12 | 2.13 |
| Napoli | 54.62 | 11 | 1.11 | 19.91 | 2 | 2.99 | 65.88 | 11 | -1.25 | 43.65 | 16 | 17.03 |
| Reggio Emilia | 52.42 | 7 | -1.09 | 19.57 | 3 | 2.65 | 66.14 | 10 | -0.99 | 33.63 | 15 | 7.01 |
| Scafati | 59.22 | 16 | 5.71 | 17.44 | 6 | 0.52 | 71.92 | 1 | 4.79 | 18.43 | 1 | -8.19 |
| Tortona | 55.73 | 13 | 2.22 | 12.90 | 15 | -4.02 | 67.58 | 7 | 0.45 | 22.92 | 5 | -3.70 |
| Trento | 49.35 | 1 | -4.16 | 17.36 | 7 | 0.44 | 65.07 | 13 | -2.06 | 24.72 | 7 | -1.90 |
| Treviso | 52.33 | 6 | -1.18 | 17.50 | 5 | 0.58 | 61.60 | 16 | -5.53 | 20.96 | 3 | -5.66 |
| Trieste | 53.18 | 10 | -0.33 | 16.23 | 12 | -0.69 | 65.63 | 12 | -1.50 | 21.50 | 4 | -5.12 |
| Udine | 52.79 | 8 | -0.72 | 16.44 | 10 | -0.48 | 71.12 | 2 | 3.99 | 27.88 | 11 | 1.26 |
| Varese | 52.09 | 5 | -1.42 | 20.90 | 1 | 3.98 | 64.00 | 15 | -3.13 | 29.84 | 13 | 3.22 |
| Venezia | 53.01 | 9 | -0.50 | 14.72 | 14 | -2.20 | 69.03 | 5 | 1.90 | 27.26 | 9 | 0.64 |
| Verona | 57.31 | 14 | 3.80 | 16.40 | 11 | -0.52 | 69.59 | 4 | 2.46 | 25.65 | 8 | -0.97 |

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
| Pallacanestro Reggiana | 52.42 | 19.57 | 66.14 | 33.63 |
| Teams Faced | 53.67 | 16.49 | 66.48 | 26.11 |
| Teams Yet To Face | 53.46 | 17.12 | 68.27 | 26.22 |
