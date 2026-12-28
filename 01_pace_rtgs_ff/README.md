# Pace, Ratings, and Four Factors

This analysis uses `BasketballAnalyzeR::fourfactors()` to compare pace, ratings, and the Four Factors across the 16 LBA teams. It then compares Pallacanestro Reggiana with the average profiles of the teams it already faced and those yet to face, as well as the league-wide averages.

## Contents

| File/Directory | Purpose |
|---|---|
| [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff.R) | R script containing the complete analysis |
| [`plots_pace_rtgs_ff/`](plots_pace_rtgs_ff/) | 9 result PNG figures |
| [`tables_pace_rtgs_ff/`](tables_pace_rtgs_ff/) | 8 CSV result tables |

## Dependencies and Input Data

The `01_pace_rtgs_ff.R` script requires `BasketballAnalyzeR`, `dplyr`, `gridExtra`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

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

The fastest-paced team is BC Roma (PACE Off ≈ 1.99), which also holds the highest PACE Def value (≈ 1.98). The slowest-paced team is Tortona (PACE Off ≈ 1.85 i.e., playing ≈ 0.14 per-minute possessions less than BC Roma), which also holds the lowest PACE Def value (≈ 1.85). Most notably, Tortona seems to play at a much slower Pace than any other LBA team, given that the second slowest-paced team is Milano (PACE Off ≈ 1.87, PACE Def ≈ 1.88), playing ≈ 0.02 per-minute possessions more than Tortona. Cantù and Udine (the third and fourth slowest-paced teams, respectively, both recording PACE Off ≈ 1.88) also seem to play at a considerably slower Pace than other LBA teams.

Pallacanestro Reggiana ranks 7th on PACE Off (≈ 1.94) and 8th on PACE Def (1.92), and on average, it seems to play at a faster PACE compared to both opponent groups and the league average, as summarized in the table below ([`05_team_pace.csv`](tables_pace_rtgs_ff/05_team_pace.csv)).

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

More in detail, Bologna has by far the best Net Rating among all LBA teams, outscoring its opponents by ≈ 17 points over 100 possessions. Additionally, it has the highest Offensive Rating league-wide (averaging ≈ 125 points over 100 possessions) despite being only the 6th fastest-paced team (PACE Off ≈ 1.95), suggesting a good offensive efficiency. Furthermore, Bologna has the 4th-best Defensive Rating in the league, conceding ≈ 108 points over 100 possessions to its opponents.

The same goes for Milano (the second-best-performing team in terms of Net Rating, outscoring its opponents by ≈ 11 points over 100 possessions), which has the 6th-highest Offensive Rating (averaging ≈ 116 points over 100 possessions) despite being the second slowest-paced team. Notably, Milano has the best Defensive Rating league-wide, conceding ≈ 106 points over 100 possessions to its opponents.

Similarly (although to a lesser extent), Napoli (the 4th-best-performing team in terms of Net Rating, outscoring its opponents by ≈ 3.5 points over 100 possessions), having the 5th-highest Offensive Rating (averaging ≈ 117 points over 100 possessions) despite being the 8th fastest-paced team (PACE Off ≈ 1.94).

Bologna, Milano, and Varese seem to be part of a "cluster" of teams whose Net Rating values are much higher than all other LBA teams. On the other hand, Tortona, Reggio Emilia, Scafati, and Cantù (achieving Net Rating values of ≈ –6, –8.1, –9.9, and –14.4, respectively) perform much worse than other LBA teams in terms of Net Rating. Cantù also records the worst Offensive Rating league-wide, averaging ≈ 103 points over 100 possessions.

A peculiar case is provided by BC Roma (ranking 12th in terms of Net Rating league-wide), which is the second-best-performing team in terms of Offensive Rating (averaging ≈ 119 points over 100 possessions) and the worst team in terms of Defensive Rating (conceding ≈ 121 points over 100 possessions).

Interestingly, Trento has the 5th-worst Offensive Rating (averaging ≈ 109 points over 100 possessions), yet it has the 5th-best Defensive Rating (conceding ≈ 110 points over 100 possessions), ranking 10th in terms of Net Rating (NRtg ≈ –1.3). Similarly, Udine records the third-worst Offensive Rating (ORtg ≈ 106) and the second-best Defensive Rating league-wide (DRtg ≈ 107), ranking 9th in terms of Net Rating (NRtg ≈ –1). In contrast, Trieste achieves the third-best Offensive Rating (ORtg ≈ 117) and the 6th-worst Defensive Rating league-wide (DRtg ≈ 116), recording the 6th-best Net Rating (NRtg ≈ 1.5).

Last but not least, Pallacanestro Reggiana ranks 15th in Offensive Rating (ORtg ≈ 106), 7th in Defensive Rating (DRtg ≈ 114), and 14th in Net Rating (NRtg ≈ −8.1). Being the 7th fastest-paced team, these data seem to suggest that the team is playing quickly on offence without scoring efficiently per possession. Generally speaking, all Pallacanestro Reggiana Ratings are worse than the respective league-wide average values, as summarized in the table below ([`06_team_rtgs.csv`](tables_pace_rtgs_ff/06_team_rtgs.csv)).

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

The three teams recording the highest eFG% Off are Bologna, BC Roma, and Varese, with eFG% Off ≈ 57.3%, ≈ 57.1%, and ≈ 56.2%, respectively. Consistently, the former two teams also achieve the best Offensive Rating values in the league. Overall, teams having high Offensive Rating values tend to rank high in eFG% Off values as well, with the most prominent exceptions being Varese (recording ORtg ≈ 115, 9th in the league) and Trieste (achieving ORtg ≈ 117, the third-highest league-wide, despite recording eFG% Off ≈ 52.9%, 9th in the league).

In terms of TO Ratio Off, Trieste is the best performing team (TO Ratio Off ≈ 14.1, ≈ 2.9 points lower than the league-wide average TO Ratio Off). On the other hand, Trento is the only team with TO Ratio Off > 20 (TO Ratio Off = 20.2, 3.2 points higher than the league-wide average TO Ratio Off).

As for REB% Off, Verona and Bologna are by far the best performing teams in the league, achieving REB% Off ≈ 37.7% and ≈ 36.8%, respectively (≈ 5.3 and 4.4 points higher than the league-wide average REB% Off, respectively). In contrast, Tortona and Cantù are the only teams in the league with REB% Off < 30%, recording REB% Off ≈ 29.8% and 26.7%, respectively (≈ 2.6 and 5.7 points lower than the league-wide average REB% Off, respectively).

Last, Maxima Roma is the best performing team in terms of FT Rate Off (≈ 31.9, ≈ 5.7 points higher than the league-wide average FT Rate Off, and the only team with FT Rate Off > 30), while Udine records the lowest (FT Rate Off ≈ 20.1, ≈ 6 points lower than the league-wide average).

As for Pallacanestro Reggiana, it ranks:
- 16th in eFG% Off (≈ 49.9%, the only LBA team with eFG% Off lower than 50% and ≈ 3.5 points lower than the league-wide average);
- 9th in TO Ratio Off (≈ 17.2, ≈ 0.2 points higher than the league-wide average);
- 13th in REB% Off (≈ 30.9%, ≈ 1.5 points lower than the league-wide average);
- 15th in FT Rate Off (≈ 20.3, ≈ 5.9 points lower than the league-wide average).

Generally speaking, all Pallacanestro Reggiana Offensive Four Factor values are worse than the respective league-wide averages, as summarized in the table below ([`07_team_off.csv`](tables_pace_rtgs_ff/07_team_off.csv)).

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

Milano and Trento are the two best teams in terms of eFG% Def, recording eFG% Def ≈ 48.6% and ≈ 50.1%, respectively. Most notably, Milano is the only team in the league with eFG% Def < 50%.

As for TO Ratio Def, Varese is the best performing team (TO Ratio Def ≈ 21.9, ≈ 4.9 points higher than the league-wide average), and the only team with TO Ratio Def > 20 league-wide. On the other hand, Cantù and Tortona have by far the second-lowest and the lowest TO Ratio Def values (≈ 13.4 and ≈ 13.1, respectively, 3.6 and ≈ 3.9 points lower than the league-wide average).

Udine and Scafati are the best teams in terms of REB% Def, recording REB% Def ≈ 71.1% and 70.7%, respectively (≈ 3.4% and ≈ 3% higher than the league-wide average, respectively). Most notably, they are the only teams in the league achieving REB% Def > 70%, along with Venezia and Cantù (REB% Def ≈ 70.5% and ≈ 70.3%, respectively). In contrast, Treviso has the lowest REB% Def in the league, recording REB% Def ≈ 62.5% (≈ 5.3% lower than the league-wide average).

Last, Scafati and Cantù are the best performing teams in terms of FT Rate Def (≈ 19 and 20.1, respectively, ≈ 7.4 and ≈ 6.3 points lower than the league-wide average). Additionally, Scafati is the only team with FT Rate Def < 20. On the other hand, Napoli has by a great deal the highest FT Rate Def, with an astonishing ≈ 39.8 (≈ 13 points higher than the league-wide average), and the only team with FT Rate Def > 35. Besides Napoli, Reggio Emilia and Varese are the only teams with FT Rate Def > 30 (≈ 33.6 and ≈ 30.3, respectively, 7.2 and ≈ 3.9 points higher than the league-wide average).

As for Pallacanestro Reggiana, it ranks:
- 9th in eFG% Def (≈ 53.1%, ≈ 0.2 points lower than the league-wide average);
- 4th in TO Ratio Def (≈ 18.9, ≈ 2 points higher than the league-wide average);
- 15th in REB% Def (≈ 65.6%, ≈ 2.2 points lower than the league-wide average);
- 15th in FT Rate Def (≈ 33.6, 7.2 points higher than the league-wide average).

Generally speaking, Pallacanestro Reggiana eFG% Def and REB% Def are lower than the respective league averages, and vice versa for its TO Ratio Def and FT Rate Def, as summarized in the table below ([`08_team_dff.csv`](tables_pace_rtgs_ff/08_team_dff.csv)).

| Team | eFG% Def | TO Ratio Def | REB% Def | FT Rate Def |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 53.13 | 18.94 | 65.57 | 33.56 |
| Teams Faced | 52.88 | 16.84 | 67.38 | 26.10 |
| Teams Yet To Face | 55.44 | 16.91 | 69.78 | 25.00 |
| League Average | 53.37 | 16.99 | 67.72 | 26.36 |
