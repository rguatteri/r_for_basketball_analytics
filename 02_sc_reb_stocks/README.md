# Scoring, Rebounding, and Stocks Composition

This analysis uses `BasketballAnalyzeR::barline()` to break down points, rebounds, steals, and blocks across the 16 LBA teams. The analysis covers team and opponent averages, each of Pallacanestro Reggiana’s nine games, league leaders in the analyzed game variables, and players on Pallacanestro Reggiana’s roster.

> **N.B.** `BasketballAnalyzeR::barline()` (along with its default option `position.bars = "stack"`) can be particularly useful when bars describe a **meaningful composition**. For instance, (per-game) scoring components do add meaningfully to (per-game) total points scored. Conversely, stacked shooting percentages do not provide a meaningful total, given that the latter can easily exceed 100%.

> When using side-by-side bars (via `position.bars = "dodge"`), the source code of `BasketballAnalyzeR::barline()` replaces zero-valued bars with a small positive value. To verify this behavior, run the code below:
```r
pbox_reggio <- subset(pbox_lba, Team == "Reggio Emilia" & MIN >= 100)
barline(data = pbox_reggio, id = "Player", bars = c("P2p", "P3p", "FTp"),
        line = "PTS", order.by = "MIN", labels.bars = c("2P%", "3P%", "FT%"),
        position.bars = "dodge",
        title = "Pallacanestro Reggiana: Player-Level Shooting Percentages")
```
> `3P%` bars for Jaime Echenique and Derek Ogbeide do display a small positive value, even though both players didn't even attempt a three-point shot.

## Contents

| File/Directory | Purpose |
|---|---|
| [`02_sc_reb_stocks.R`](02_sc_reb_stocks.R) | R script containing the complete analysis |
| [`plots_sc_reb_stocks/`](plots_sc_reb_stocks/) | 18 result PNG figures |
| [`tables_sc_reb_stocks/`](tables_sc_reb_stocks/) | 18 CSV result tables |

## Dependencies and Input Data

[`02_sc_reb_stocks.R`](02_sc_reb_stocks.R) requires `BasketballAnalyzeR`, `dplyr`, and `gridExtra`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`tbox_lba_full.csv`](../00_data/tbox_lba_full.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), [`obox_lba_full.csv`](../00_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/pbox_lba.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Scoring Composition:** break down points scored into points from two-pointers (2 × makes), three-pointers (3 × makes), and free throws to investigate which is the main point source of a given team and/or player.; the scoring composition is read alongside Offensive Effective Field Goal Percentage (eFG%), which accounts for three-pointers being worth more than two-pointers.
- **Rebounding Composition:** split total rebounds into offensive and defensive rebounds; the rebounding composition is read alongside Offensive Rebounding Percentage (REB% Off), which puts offensive rebounds in the context of available opportunities.
- **STOCKS Composition:** steals and blocks are combined as stocks; their composition is read alongside Offensive Turnovers per Possession (TO Ratio Off) for team and opponent comparisons, and turnovers per game for player comparisons.
- **Focus on Pallacanestro Reggiana:** compare Reggio Emilia with the mean of each opponent group; in the focus plots, red identifies Pallacanestro Reggiana, black marks teams already faced, and grey marks teams yet to face.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, the `teams_faced` vector, and the selected-team colour mapping. Please note that in the `teams_faced` vector, teams must be listed based on the order they were faced by the analyzed team according to the official LBA schedule. 


# Results: Scoring Composition

## Teams

Pallacanestro Reggiana scores ≈ 83.3 points per game (12th league-wide), below the per-game average of both the teams already faced (≈ 87.5) and those yet to face (≈ 89.8) ([`01_avg_sc_lba_focus.csv`](tables_sc_reb_stocks/01_avg_sc_lba_focus.csv)). Its eFG% Off (≈ 50.9%) was also below both groups (and third-worst league-wide, leading only Udine and Cantù with eFG% ≈ 49.3% and ≈ 49.2%, respectively).

On average, Pallacanestro Reggiana scores ≈ 39.8 points per game from 2-pointers (11th league-wide), ≈ 28.3 from 3-pointers (8th league-wide), and ≈ 15.2 from free throws (third-worst league wide and leading only Scafati and Udine, both averaging ≈ 14.8 points from free throws).

The average scoring composition of each LBA team is visualized in the barline plot below ([`01_avg_sc_lba.png`](plots_sc_reb_stocks/01_avg_sc_lba.png)).

![Average team scoring composition](plots_sc_reb_stocks/01_avg_sc_lba.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 83.33 | 39.78 | 36.89 | 53.92 | 28.33 | 30.00 | 31.48 | 15.22 | 21.56 | 70.62 | 50.91 |
| Teams Faced | 87.48 | 40.07 | 37.09 | 54.01 | 29.44 | 28.30 | 34.53 | 17.96 | 24.28 | 74.07 | 53.15 |
| Teams Yet To Face | 89.76 | 42.59 | 38.80 | 54.88 | 30.22 | 28.06 | 36.08 | 16.94 | 22.37 | 75.87 | 54.38 |

It is worth noting that on average, Pallacanestro Reggiana attempts 30 threes per game (the 6th-most league-wide), yet it only shoots with ≈ 31.5% from the 3-point line (the second-least league-wide and leading only Udine, which is shooting with ≈ 29.3% from the 3-point line). Additionally, it only averages ≈ 21.6 free throw attempts per game (the 4th-least league-wide, tied with Napoli and leading only BC Roma and Udine with ≈ 19.2 and 18.9, respectively), converting them with FT% ≈ 70.6% (third-least league-wide and leading only Varese and Scafati, shooting with ≈ 70.5% and 65.5%, respectively, from the free throw line).

Last, a peculiar case is provided by Treviso, averaging ≈ 90.8 points per game (5th league-wide). This team scores from and shoots the most 2-pointers among all LBA teams (AVG P2S ≈ 47.8, tied with Bologna; AVG P2A ≈ 44.9), while scoring the less 3-pointers league-wide (≈ 22.7) and leading only Scafati in terms of average 3-pointers attempted (≈ 23.4). Additionally, it ranks second in terms of average points scored from free throws (≈ 20.3, trailing only Trieste) and first in average free throws attempted (≈ 28.3).

## Opponents

On average, opponents scored 86 points per game against Pallacanestro Reggiana, which therefore ranks as the 6th-best defense in terms of this statistic league-wide. As detailed in the barline plot ([`02_avg_sc_lba_opp.png`](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)) and table below ([`02_avg_sc_lba_opp_focus.csv`](tables_sc_reb_stocks/02_avg_sc_lba_opp_focus.csv)), opponents scored fewer points from two-pointers than Reggio did (≈ 33.8, the second-least league-wide and trailing only Napoli's ≈ 33.1), but more from three-pointers (≈ 31.3, the 4th-most in the league) and free throws (≈ 20.9, the third-most league-wide).

![Average scoring composition against each team](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 86.00 | 33.78 | 31.44 | 53.71 | 31.33 | 30.67 | 34.06 | 20.89 | 27.22 | 76.73 | 52.42 |
| Teams Faced | 88.64 | 42.17 | 38.60 | 54.66 | 29.33 | 28.05 | 34.98 | 17.14 | 23.26 | 73.38 | 53.67 |
| Teams Yet To Face | 87.57 | 40.44 | 37.43 | 54.00 | 29.89 | 28.31 | 35.13 | 17.24 | 22.96 | 75.11 | 53.46 |

Most notably, Pallacanestro Reggiana concedes the second-least 2-point attempts per game (≈ 31.4; only Napoli allows less, with ≈ 30.2), yet it allows its opponents the third-most 3-point attempts per game (≈ 30.7; only BC Roma and Treviso concede more, with ≈ 30.9 and 32.8, respectively). Additionally, it concedes the third-most free throw attempts per game (≈ 27.2; only BC Roma and Napoli concede more, with ≈ 27.9 and ≈ 31.3, respectively), and the third-highest free throw percentage (≈ 76.7%; only Maxima Roma and Napoli concede more, with ≈ 80.3% and ≈ 80.5%, respectively).

## Game-By-Game: Pallacanestro Reggiana

The barline plot ([`03_gbg_sc_team.png`](plots_sc_reb_stocks/03_gbg_sc_team.png)) and table below ([`03_gbg_sc_team.csv`](tables_sc_reb_stocks/03_gbg_sc_team.csv)) break down the game-by-game scoring composition of Pallacanestro Reggiana over the games it played so far in the season.

![Reggiana scoring by game](plots_sc_reb_stocks/03_gbg_sc_team.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 78 | 30 | 32 | 46.90 | 39 | 36 | 36.10 | 9 | 14 | 64.30 | 50.70 |
| 2 - Napoli | 93 | 26 | 29 | 44.80 | 39 | 32 | 40.60 | 28 | 38 | 73.70 | 53.30 |
| 3 - Tortona | 93 | 46 | 38 | 60.50 | 24 | 29 | 27.60 | 23 | 30 | 76.70 | 52.20 |
| 4 - Verona | 81 | 40 | 35 | 57.10 | 30 | 30 | 33.30 | 11 | 16 | 68.80 | 53.80 |
| 5 - Cantù | 81 | 36 | 41 | 43.90 | 33 | 28 | 39.30 | 12 | 18 | 66.70 | 50.00 |
| 6 - Treviso | 68 | 36 | 39 | 46.20 | 15 | 33 | 15.20 | 17 | 27 | 63.00 | 35.40 |
| 7 - Venezia | 78 | 54 | 42 | 64.30 | 12 | 30 | 13.30 | 12 | 15 | 80.00 | 45.80 |
| 8 - Varese | 84 | 48 | 38 | 63.20 | 24 | 24 | 33.30 | 12 | 19 | 63.20 | 58.10 |
| 9 - Trieste | 94 | 42 | 38 | 55.30 | 39 | 28 | 46.40 | 13 | 17 | 76.50 | 61.40 |

The most efficient shooting performance of Pallacanestro Reggiana came against Trieste on Round 9 (eFG% Off ≈ 61.4%), following that against Varese on Round 8 (eFG% Off ≈ 58.1%, the second-most efficient). Interestingly, these two shooting performances came right after the two worst ones, which occurred on Round 6 (eFG% Off ≈ 35.4%) and 7 (eFG% Off ≈ 45.8%) against Treviso and Venezia, respectively. Over these four games, Pallacanestro Reggiana indeed scored increasingly more points (68, 78, 84, and 94); more in detail, over Rounds 7, 8, and 9, the number of points scored from 2-pointers kept decreasing (54, 48, and 42, respectively; first, second-, and 4th-best, respectively), while those scored from 3-pointers kept increasing (12, 24, and 39, respectively; worst, 6th, and best, respectively).

## Game By Game: Pallacanestro Reggiana Opponents

The barline plot ([`04_gbg_sc_team_opp.png`](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)) and table below ([`04_gbg_sc_opp.csv`](tables_sc_reb_stocks/04_gbg_sc_opp.csv)) break down the game-by-game scoring composition of the teams Pallacanestro Reggiana faced over the games it played so far in the season.

![Reggiana opponents’ scoring by game](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 83 | 24 | 22 | 54.55 | 36 | 38 | 31.58 | 23 | 27 | 85.19 | 50 |
| 2 - Napoli | 99 | 38 | 31 | 61.29 | 30 | 27 | 37.04 | 31 | 36 | 86.11 | 58.60 |
| 3 - Tortona | 86 | 40 | 40 | 50.00 | 30 | 25 | 40.00 | 16 | 22 | 72.73 | 53.80 |
| 4 - Verona | 94 | 38 | 29 | 65.52 | 33 | 33 | 33.33 | 23 | 29 | 79.31 | 57.30 |
| 5 - Cantù | 60 | 36 | 39 | 46.15 | 15 | 25 | 20.00 | 9 | 19 | 47.37 | 39.80 |
| 6 - Treviso | 81 | 28 | 35 | 40.00 | 30 | 30 | 33.33 | 23 | 30 | 76.67 | 44.60 |
| 7 - Venezia | 83 | 30 | 31 | 48.39 | 30 | 32 | 31.25 | 23 | 31 | 74.19 | 47.60 |
| 8 - Varese | 99 | 44 | 30 | 73.33 | 42 | 32 | 43.75 | 13 | 20 | 65 | 69.40 |
| 9 - Trieste | 89 | 26 | 26 | 50.00 | 36 | 34 | 35.29 | 27 | 31 | 87.10 | 51.70 |

Between Round 5 and Round 8, Pallacanestro Reggiana conceded an increasingly higher eFG% (≈ 39.8%, ≈ 44.6%, ≈ 47.6%, and ≈ 69.4%, against Cantù, Treviso, Venezia, and Varese, respectively). Additionally, Varese and Napoli each scored 99 points, but in different ways: Varese scored 42 points from beyond the arc; Napoli scored 31 at the free throw line.

## LBA Scoring Leaders

The barline plot ([`05_avg_sc_lba_players_top10.png`](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)) and table below ([`05_avg_sc_lba_players_top10.csv`](tables_sc_reb_stocks/05_avg_sc_lba_players_top10.csv)) break down the scoring profiles of the league’s ten best scorers. Most notably, Treviso and Trieste feature two players each (DeWayne Russel and JP Macura for Treviso, Lajae Jones and Langston Galloway for Trieste).

![Scoring profiles of the league’s leading scorers](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)

| Player | Team | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Quincy Olivari | Trento | 9 | 21.56 | 5.56 | 5.89 | 47.17 | 12.00 | 9.33 | 42.86 | 4.00 | 4.89 | 81.82 | 57.66 |
| Hunter Hale | Varese | 9 | 21.22 | 5.11 | 6.00 | 42.59 | 12.00 | 10.33 | 38.71 | 4.11 | 4.78 | 86.05 | 52.38 |
| DeWayne Russell | Treviso | 9 | 18.89 | 9.78 | 9.11 | 53.66 | 5.33 | 5.22 | 34.04 | 3.78 | 4.22 | 89.47 | 52.71 |
| JP Macura | Treviso | 9 | 18.22 | 8.00 | 7.33 | 54.55 | 7.00 | 6.89 | 33.87 | 3.22 | 4.00 | 80.56 | 52.73 |
| Lajae Jones | Trieste | 9 | 18.22 | 6.00 | 6.56 | 45.76 | 8.67 | 8.22 | 35.14 | 3.56 | 4.67 | 76.19 | 49.62 |
| Jahmi'us Ramsey | Napoli | 7 | 17.71 | 6.57 | 6.14 | 53.49 | 7.71 | 5.86 | 43.90 | 3.43 | 3.86 | 88.89 | 59.52 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 6.89 | 5.67 | 60.78 | 7.33 | 6.67 | 36.67 | 3.44 | 3.89 | 88.57 | 57.66 |
| Raequan Battle | Udine | 9 | 17.33 | 7.11 | 6.33 | 56.14 | 6.33 | 7.67 | 27.54 | 3.89 | 4.33 | 89.74 | 48.02 |
| Langston Galloway | Trieste | 9 | 16.78 | 3.78 | 4.78 | 39.53 | 10.00 | 8.00 | 41.67 | 3.00 | 3.44 | 87.10 | 53.91 |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6.50 | 6.38 | 50.98 | 6.75 | 4.75 | 47.37 | 3.38 | 5.00 | 67.50 | 59.55 |

Quincy Olivari and Hunter Hale each average 12 points from three-pointers (the most league-wide) on ≈ 9.3 and ≈ 10.3 attempts per game, respectively (second-most and the most league-wide, respectively), helping them lead the league at ≈ 21.6 and ≈ 21.2 points per game, respectively. Notably, Olivari shoots with eFG% ≈ 57.7%, the third-highest among the 10 best LBA scorers and trailing only Jahmi'us Ramsey and Charlie Moore (which are shooting with eFG% ≈ 59.6% and ≈ 59.5%, respectively).

Other players rely more heavily on two-pointers. For instance, DeWayne Russell scores ≈ 9.8 of his ≈ 18.9 points per game (third-best LBA scorer) from two-pointers, on ≈ 9.1 two-point attempts per game (the second-most league-wide).

## Pallacanestro Reggiana Scorers

The barline plot ([`06_avg_sc_team_players.png`](plots_sc_reb_stocks/06_avg_sc_team_players.png)) and table below ([`06_avg_sc_team.csv`](tables_sc_reb_stocks/06_avg_sc_team.csv)) break down the scoring profiles of Pallacanestro Reggiana players. Jaylen Barford led the players included in the analysis with 16 points per game (the 12th best LBA scorer), ahead of Riccardo Visconti at 11. These are the only two players of this subset currently averaging more than 10 points per game.

![Scoring profiles of Reggiana players](plots_sc_reb_stocks/06_avg_sc_team_players.png)

| Player | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Jaylen Barford | 9 | 16.00 | 8.22 | 8.78 | 46.84 | 5.33 | 6.89 | 25.81 | 2.44 | 3.22 | 75.86 | 43.26 |
| Riccardo Visconti | 9 | 11.00 | 3.33 | 2.78 | 60.00 | 5.00 | 4.89 | 34.09 | 2.67 | 2.78 | 96.00 | 54.35 |
| Jaime Echenique | 8 | 8.75 | 7.75 | 5.75 | 67.39 | 0.00 | 0.00 | 0.00 | 1.00 | 2.38 | 42.11 | 67.39 |
| Luca Severini | 9 | 8.33 | 1.78 | 1.33 | 66.67 | 5.67 | 4.56 | 41.46 | 0.89 | 1.22 | 72.73 | 63.21 |
| Rob Edwards | 8 | 8.00 | 3.50 | 4.50 | 38.89 | 2.62 | 3.00 | 29.17 | 1.88 | 2.38 | 78.95 | 40.83 |
| Derek Ogbeide | 8 | 7.25 | 5.25 | 4.12 | 63.64 | 0.00 | 0.00 | 0.00 | 2.00 | 3.25 | 61.54 | 63.64 |
| Speedy Smith | 5 | 7.00 | 1.60 | 1.60 | 50.00 | 2.40 | 3.40 | 23.53 | 3.00 | 4.00 | 75.00 | 40.00 |
| JT Thor | 9 | 6.33 | 4.00 | 4.11 | 48.65 | 1.67 | 2.89 | 19.23 | 0.67 | 1.33 | 50.00 | 40.48 |
| Lorenzo Uglietti | 9 | 5.89 | 2.89 | 2.78 | 52.00 | 2.00 | 1.22 | 54.55 | 1.00 | 1.78 | 56.25 | 61.11 |
| Tomas Woldetensae | 5 | 2.80 | 1.60 | 1.20 | 66.67 | 1.20 | 2.80 | 14.29 | 0.00 | 0.40 | 0.00 | 35.00 |

Jaime Echenique scored 7.75 of his 8.75 points per game from two-pointers and attempted no threes.

# Results: Rebounding Composition

The bars separate offensive and defensive rebounds. In the team figures, the line shows the percentage of available offensive rebounds secured; the player figures show counts per game, not rebound percentages.

### Team rebounding

Reggiana collected 35.78 rebounds per game, fewer than either opponent group. Its 12.33 offensive rebounds were close to both groups’ averages, but it recovered a smaller share of its offensive rebounding opportunities (30.66%).

Average team rebounding composition ([`07_avg_reb_lba.png`](plots_sc_reb_stocks/07_avg_reb_lba.png)); Team rebounding: Reggiana and opponent groups ([`07_avg_reb_lba_focus.csv`](tables_sc_reb_stocks/07_avg_reb_lba_focus.csv)).

![Average team rebounding composition](plots_sc_reb_stocks/07_avg_reb_lba.png)

| Team | AVG REB | AVG OREB | AVG DREB | REB% |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 35.78 | 12.33 | 23.44 | 30.66 |
| Teams Faced | 37.01 | 12.26 | 24.75 | 33.25 |
| Teams Yet To Face | 37.17 | 12.06 | 25.11 | 32.82 |

### Opponent rebounding

Reggiana’s opponents averaged 39.89 rebounds, including 27.89 defensive rebounds. The difference in defensive rebounds accounted for the overall gap: Reggiana actually collected slightly more offensive rebounds than its opponents (12.33 versus 12.00).

Average rebounding composition against each team ([`08_avg_reb_lba_opp.png`](plots_sc_reb_stocks/08_avg_reb_lba_opp.png)); Rebounding against: Reggiana and opponent groups ([`08_avg_reb_lba_opp_focus.csv`](tables_sc_reb_stocks/08_avg_reb_lba_opp_focus.csv)).

![Average rebounding composition against each team](plots_sc_reb_stocks/08_avg_reb_lba_opp.png)

| Team | AVG REB | AVG OREB | AVG DREB | REB% |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 39.89 | 12 | 27.89 | 33.86 |
| Teams Faced | 37.09 | 12.51 | 24.58 | 33.52 |
| Teams Yet To Face | 36.37 | 11.74 | 24.63 | 31.73 |

### Reggiana game by game

Reggiana’s best rebounding game came against Treviso: 53 total, including 22 offensive rebounds. Against Verona it secured just 24 total rebounds, 15 of them defensive.

Reggiana rebounding by game ([`09_gbg_reb_team.png`](plots_sc_reb_stocks/09_gbg_reb_team.png)); Reggiana rebounding by game and opponent rankings ([`09_gbg_reb_team.csv`](tables_sc_reb_stocks/09_gbg_reb_team.csv)).

![Reggiana rebounding by game](plots_sc_reb_stocks/09_gbg_reb_team.png)

| Opponent | REB | REB Ranking | OREB | OREB Ranking | DREB | DREB Off Ranking | REB% | REB% Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 34 | 5 | 11 | 5 | 23 | 6 | 26.83 | 7 |
| 2 - Napoli | 34 | 5 | 16 | 2 | 18 | 7 | 39.02 | 2 |
| 3 - Tortona | 39 | 2 | 8 | 9 | 31 | 1 | 19.51 | 9 |
| 4 - Verona | 24 | 9 | 9 | 7 | 15 | 9 | 25.71 | 8 |
| 5 - Cantù | 38 | 4 | 12 | 4 | 26 | 3 | 27.91 | 5 |
| 6 - Treviso | 53 | 1 | 22 | 1 | 31 | 1 | 42.31 | 1 |
| 7 - Venezia | 39 | 2 | 14 | 3 | 25 | 4 | 34.15 | 3 |
| 8 - Varese | 27 | 8 | 9 | 7 | 18 | 7 | 27.27 | 6 |
| 9 - Trieste | 34 | 5 | 10 | 6 | 24 | 5 | 28.57 | 4 |

### Opponents game by game

Verona recovered 46.4% of its own misses against Reggiana. Tortona recovered only 20.51% in Round 3, when each team recorded eight offensive rebounds.

Reggiana opponents’ rebounding by game ([`10_gbg_reb_team_opp.png`](plots_sc_reb_stocks/10_gbg_reb_team_opp.png)); Reggiana opponents’ rebounding by game and opponent rankings ([`10_gbg_reb_opp.csv`](tables_sc_reb_stocks/10_gbg_reb_opp.csv)).

![Reggiana opponents’ rebounding by game](plots_sc_reb_stocks/10_gbg_reb_team_opp.png)

| Opponent | REB | REB Ranking | OREB | OREB Ranking | DREB | DREB Off Ranking | REB% | REB% Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 40 | 5 | 10 | 7 | 30 | 3 | 30.30 | 7 |
| 2 - Napoli | 37 | 7 | 12 | 4 | 25 | 7 | 40 | 3 |
| 3 - Tortona | 41 | 3 | 8 | 9 | 33 | 1 | 20.51 | 9 |
| 4 - Verona | 39 | 6 | 13 | 3 | 26 | 6 | 46.43 | 1 |
| 5 - Cantù | 49 | 1 | 18 | 1 | 31 | 2 | 40.91 | 2 |
| 6 - Treviso | 41 | 3 | 11 | 5 | 30 | 3 | 26.19 | 8 |
| 7 - Venezia | 42 | 2 | 15 | 2 | 27 | 5 | 37.50 | 4 |
| 8 - Varese | 34 | 9 | 10 | 7 | 24 | 9 | 35.71 | 5 |
| 9 - Trieste | 36 | 8 | 11 | 5 | 25 | 7 | 31.43 | 6 |

### League rebounding leaders

Verona’s Mike Tobey led with 10.44 rebounds per game, including 4.22 offensive rebounds. Lajae Jones ranked second at 9.11; he averaged more defensive rebounds than Tobey (6.56 versus 6.22).

Rebounding profiles of the league’s leading rebounders ([`11_avg_reb_lba_players_top10.png`](plots_sc_reb_stocks/11_avg_reb_lba_players_top10.png)); League rebounding leaders ([`11_avg_reb_lba_players_top10.csv`](tables_sc_reb_stocks/11_avg_reb_lba_players_top10.csv)).

![Rebounding profiles of the league’s leading rebounders](plots_sc_reb_stocks/11_avg_reb_lba_players_top10.png)

| Player | Team | AVG REB | AVG OREB | AVG DREB |
| --- | --- | ---: | ---: | ---: |
| Mike Tobey | Verona | 10.44 | 4.22 | 6.22 |
| Lajae Jones | Trieste | 9.11 | 2.56 | 6.56 |
| Ze'Rik Onyema | Scafati | 6.89 | 2 | 4.89 |
| Skylar Spencer | Udine | 6.56 | 3.11 | 3.44 |
| Dominik Olejniczak | Tortona | 6.33 | 2.56 | 3.78 |
| Miro Bilan | Maxima Roma | 6.22 | 2.78 | 3.44 |
| Jordan Bayehe | Trento | 6.12 | 2 | 4.12 |
| Brekkott Chapman | Treviso | 6.11 | 2.44 | 3.67 |
| Mouhamet Rassoul Diouf | Bologna | 6 | 2.11 | 3.89 |
| Ismael Kamagate | Varese | 6 | 2.67 | 3.33 |

### Reggiana rebounders

Derek Ogbeide led Reggiana with 5.88 rebounds per game, 4.38 of them defensive. JT Thor ranked second at 4.00, ahead of Luca Severini at 3.78.

Rebounding profiles of Reggiana players ([`12_avg_reb_team_players.png`](plots_sc_reb_stocks/12_avg_reb_team_players.png)); Reggiana player rebounding ([`12_avg_reb_team.csv`](tables_sc_reb_stocks/12_avg_reb_team.csv)).

![Rebounding profiles of Reggiana players](plots_sc_reb_stocks/12_avg_reb_team_players.png)

| Player | AVG REB | AVG OREB | AVG DREB |
| --- | ---: | ---: | ---: |
| Derek Ogbeide | 5.88 | 1.50 | 4.38 |
| JT Thor | 4 | 1.33 | 2.67 |
| Luca Severini | 3.78 | 1.78 | 2 |
| Jaime Echenique | 3.75 | 0.88 | 2.88 |
| Jaylen Barford | 3.67 | 1 | 2.67 |
| Lorenzo Uglietti | 3.22 | 1.33 | 1.89 |
| Speedy Smith | 3 | 0.20 | 2.80 |
| Rob Edwards | 2.75 | 0.88 | 1.88 |
| Tomas Woldetensae | 2.20 | 0.80 | 1.40 |
| Riccardo Visconti | 2.11 | 0.78 | 1.33 |

## Steals and Blocks

“Stocks” is the sum of steals and blocks. The team figures place this count alongside turnover ratio; a block need not produce a turnover, so stocks are not a count of possessions won.

### Team stocks

Reggiana averaged 10.89 stocks, including 7.89 steals and 3.00 blocks. That was more than the average of both the teams it had faced (8.59) and those still to face (9.15).

Average team stocks composition ([`13_avg_stocks_lba.png`](plots_sc_reb_stocks/13_avg_stocks_lba.png)); Team stocks: Reggiana and opponent groups ([`13_avg_stocks_lba_focus.csv`](tables_sc_reb_stocks/13_avg_stocks_lba_focus.csv)).

![Average team stocks composition](plots_sc_reb_stocks/13_avg_stocks_lba.png)

| Team | AVG STOCKS | AVG STL | AVG BLK | TO Ratio |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 10.89 | 7.89 | 3 | 17.59 |
| Teams Faced | 8.59 | 6.12 | 2.47 | 17.28 |
| Teams Yet To Face | 9.15 | 6.70 | 2.44 | 16.26 |

### Opponent stocks

Opponents averaged 8.89 stocks against Reggiana, two fewer per game than Reggiana recorded. They also turned the ball over at a higher rate (19.57 versus 17.59).

Average stocks composition against each team ([`14_avg_stocks_lba_opp.png`](plots_sc_reb_stocks/14_avg_stocks_lba_opp.png)); Stocks against: Reggiana and opponent groups ([`14_avg_stocks_lba_opp_focus.csv`](tables_sc_reb_stocks/14_avg_stocks_lba_opp_focus.csv)).

![Average stocks composition against each team](plots_sc_reb_stocks/14_avg_stocks_lba_opp.png)

| Team | AVG STOCKS | AVG STL | AVG BLK | TO Ratio |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 8.89 | 6.89 | 2 | 19.57 |
| Teams Faced | 9.14 | 6.58 | 2.56 | 16.49 |
| Teams Yet To Face | 8.67 | 6.19 | 2.48 | 17.12 |

### Reggiana game by game

Reggiana’s steals rose from four to six, eight, and finally 12 over rounds 6–9. Its 17 stocks against Trieste were its highest total, but it also committed 18 turnovers in that game.

Reggiana stocks by game ([`15_gbg_stocks_team.png`](plots_sc_reb_stocks/15_gbg_stocks_team.png)); Reggiana stocks and turnovers by game ([`15_gbg_stocks_team.csv`](tables_sc_reb_stocks/15_gbg_stocks_team.csv)).

![Reggiana stocks by game](plots_sc_reb_stocks/15_gbg_stocks_team.png)

| Opponent | STOCKS | STOCKS Ranking | STL | STL Ranking | BLK | BLK Ranking | TOV | TOV Ranking | TO Ratio | TO Ratio Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 11 | 3 | 10 | 3 | 1 | 8 | 19 | 1 | 23.13 | 1 |
| 2 - Napoli | 10 | 5 | 8 | 4 | 2 | 5 | 16 | 3 | 20.59 | 4 |
| 3 - Tortona | 11 | 3 | 6 | 6 | 5 | 1 | 5 | 9 | 6.48 | 9 |
| 4 - Verona | 8 | 9 | 6 | 6 | 2 | 5 | 14 | 6 | 18.17 | 6 |
| 5 - Cantù | 13 | 2 | 11 | 2 | 2 | 5 | 12 | 7 | 15.60 | 7 |
| 6 - Treviso | 9 | 7 | 4 | 9 | 5 | 1 | 15 | 5 | 19.51 | 5 |
| 7 - Venezia | 10 | 5 | 6 | 6 | 4 | 4 | 8 | 8 | 11.02 | 8 |
| 8 - Varese | 9 | 7 | 8 | 4 | 1 | 8 | 16 | 3 | 20.68 | 3 |
| 9 - Trieste | 17 | 1 | 12 | 1 | 5 | 1 | 18 | 2 | 22.09 | 2 |

### Opponents game by game

Trieste recorded 12 stocks against Reggiana, compared with five for Tortona. All nine of Trento’s stocks in the opening round were steals; it did not block a Reggiana shot.

Reggiana opponents’ stocks by game ([`16_gbg_stocks_team_opp.png`](plots_sc_reb_stocks/16_gbg_stocks_team_opp.png)); Reggiana opponents’ stocks and turnovers by game ([`16_gbg_stocks_opp.csv`](tables_sc_reb_stocks/16_gbg_stocks_opp.csv)).

![Reggiana opponents’ stocks by game](plots_sc_reb_stocks/16_gbg_stocks_team_opp.png)

| Opponent | STOCKS | STOCKS Ranking | STL | STL Ranking | BLK | BLK Ranking | TOV | TOV Ranking | TO Ratio | TO Ratio Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 9 | 5 | 9 | 1 | 0 | 9 | 21 | 1 | 25.34 | 2 |
| 2 - Napoli | 10 | 4 | 9 | 1 | 1 | 7 | 14 | 5 | 18.46 | 5 |
| 3 - Tortona | 5 | 9 | 4 | 8 | 1 | 7 | 14 | 5 | 17.35 | 6 |
| 4 - Verona | 7 | 7 | 4 | 8 | 3 | 1 | 11 | 8 | 15.12 | 8 |
| 5 - Cantù | 8 | 6 | 5 | 6 | 3 | 1 | 19 | 2 | 25.90 | 1 |
| 6 - Treviso | 11 | 2 | 8 | 5 | 3 | 1 | 11 | 8 | 14.07 | 9 |
| 7 - Venezia | 7 | 7 | 5 | 6 | 2 | 5 | 12 | 7 | 16.30 | 7 |
| 8 - Varese | 11 | 2 | 9 | 1 | 2 | 5 | 17 | 3 | 21.85 | 3 |
| 9 - Trieste | 12 | 1 | 9 | 1 | 3 | 1 | 17 | 3 | 21.35 | 4 |

### League stocks leaders

Lajae Jones led with 3.44 stocks per game, split almost evenly between steals (1.78) and blocks (1.67). JP Macura’s 2.44 stocks came mostly from steals (2.11). Ties at the ranking cutoff leave 12 players in the table.

Stocks profiles of the league leaders ([`17_avg_stocks_lba_players_top10.png`](plots_sc_reb_stocks/17_avg_stocks_lba_players_top10.png)); League stocks leaders (ties included) ([`17_avg_stocks_lba_players_top10.csv`](tables_sc_reb_stocks/17_avg_stocks_lba_players_top10.csv)).

![Stocks profiles of the league leaders](plots_sc_reb_stocks/17_avg_stocks_lba_players_top10.png)

| Player | Team | AVG STOCKS | AVG STL | AVG BLK | AVG TOV |
| --- | --- | ---: | ---: | ---: | ---: |
| Lajae Jones | Trieste | 3.44 | 1.78 | 1.67 | 1.22 |
| Markel Brown | Napoli | 2.80 | 2 | 0.80 | 1.40 |
| JP Macura | Treviso | 2.44 | 2.11 | 0.33 | 1.33 |
| RJ Melendez | Verona | 2.33 | 1.44 | 0.89 | 1.56 |
| Kelly Olynyk | BC Roma | 2.17 | 1.67 | 0.50 | 2.33 |
| JT Thor | Reggio Emilia | 1.89 | 0.89 | 1 | 2 |
| Ze'Rik Onyema | Scafati | 1.89 | 0.78 | 1.11 | 1.22 |
| Charlie Edward Moore | Scafati | 1.88 | 1.88 | 0 | 4.62 |
| Savion Flagg | Cantù | 1.78 | 1.67 | 0.11 | 2.78 |
| John Brown | Maxima Roma | 1.78 | 1.67 | 0.11 | 1 |
| Selom Mawugbe | Trento | 1.78 | 0.78 | 1 | 1.44 |
| Skylar Spencer | Udine | 1.78 | 0.67 | 1.11 | 1.33 |

### Reggiana players

JT Thor led the team with 1.89 stocks per game, including 1.00 block. Speedy Smith’s 1.40 stocks per game all came from steals.

Stocks profiles of Reggiana players ([`18_avg_stocks_team.png`](plots_sc_reb_stocks/18_avg_stocks_team.png)); Reggiana player stocks and turnovers ([`18_avg_stocks_team.csv`](tables_sc_reb_stocks/18_avg_stocks_team.csv)).

![Stocks profiles of Reggiana players](plots_sc_reb_stocks/18_avg_stocks_team.png)

| Player | AVG STOCKS | AVG STL | AVG BLK | AVG TOV |
| --- | ---: | ---: | ---: | ---: |
| JT Thor | 1.89 | 0.89 | 1 | 2 |
| Speedy Smith | 1.40 | 1.40 | 0 | 0.80 |
| Derek Ogbeide | 1.25 | 0.62 | 0.62 | 1.38 |
| Jaime Echenique | 1.25 | 0.25 | 1 | 0.88 |
| Luca Severini | 1.22 | 1 | 0.22 | 1 |
| Riccardo Visconti | 1.11 | 1.11 | 0 | 0.56 |
| Jaylen Barford | 0.89 | 0.78 | 0.11 | 1.44 |
| Lorenzo Uglietti | 0.89 | 0.89 | 0 | 2.11 |
| Tomas Woldetensae | 0.80 | 0.60 | 0.20 | 0.80 |
| Rob Edwards | 0.50 | 0.50 | 0 | 2 |
