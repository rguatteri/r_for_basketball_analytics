# Scoring, Rebounding, and Stocks Composition

This analysis uses `BasketballAnalyzeR::barline()` to break down points, rebounds, steals, and blocks across the 16 LBA teams. The analysis covers team and opponent averages, each of Pallacanestro Reggiana’s nine games, league leaders in the analyzed game variables, and players on Pallacanestro Reggiana’s roster. Assists and turnovers (along with their relationship with scoring performances) are covered in a distinct directory ([`03_ast/`](../03_ast/)).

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

The `02_sc_reb_stocks.R` script requires `BasketballAnalyzeR`, `dplyr`, and `gridExtra`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv), [`tbox_lba_full.csv`](../00_data/tables_data/tbox_lba_full.csv), [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), [`obox_lba_full.csv`](../00_data/tables_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Scoring Composition:** break down points scored into points from two-pointers (2 × makes), three-pointers (3 × makes), and free throws to investigate which is the main point source of a given team and/or player.; the scoring composition is read alongside Offensive Effective Field Goal Percentage (eFG% Off), which accounts for three-pointers being worth more than two-pointers.
- **Rebounding Composition:** split total rebounds into offensive and defensive rebounds; the rebounding composition is read alongside Offensive Rebounding Percentage (REB% Off), which puts offensive rebounds in the context of available opportunities.
- **STOCKS Composition:** steals and blocks are combined as stocks; their composition is read alongside Offensive Turnovers per Possession (TO Ratio Off) for team and opponent comparisons, and turnovers per game for player comparisons.
- **Focus on Pallacanestro Reggiana:** compare Reggio Emilia with the mean of each opponent group and the league-wide average; in the focus plots, red identifies Pallacanestro Reggiana, black marks teams already faced, and grey marks teams yet to face.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, and the selected-team colour mapping.


# Results: Scoring Composition

## Teams

Pallacanestro Reggiana scores ≈ 83.3 points per game (12th league-wide), below the per-game average of both the teams already faced (≈ 87.5) and those yet to face (≈ 89.8) ([`01_avg_sc_lba_focus.csv`](tables_sc_reb_stocks/01_avg_sc_lba_focus.csv)). Its eFG% Off (≈ 50.9%) was also below both groups (and third-worst league-wide, leading only Udine and Cantù with eFG% ≈ 49.3% and ≈ 49.2%, respectively).

On average, Pallacanestro Reggiana scores ≈ 39.8 points per game from 2-pointers (11th league-wide), ≈ 28.3 from 3-pointers (8th league-wide), and ≈ 15.2 from free throws (third-worst league wide and leading only Scafati and Udine, both averaging ≈ 14.8 points from free throws).

The average scoring composition of each LBA team is visualized in the barline plot below ([`01_avg_sc_lba.png`](plots_sc_reb_stocks/01_avg_sc_lba.png)).

![Average team scoring composition](plots_sc_reb_stocks/01_avg_sc_lba.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 81.75 | 38.17 | 37.33 | 51.12 | 29.75 | 30.75 | 32.25 | 13.83 | 20.17 | 68.60 | 49.88 |
| Teams Faced | 89.26 | 41.29 | 37.63 | 54.89 | 29.71 | 28.37 | 34.86 | 18.26 | 24.39 | 74.96 | 53.76 |
| Teams Yet To Face | 86.53 | 41.67 | 38.33 | 54.47 | 29.92 | 29.17 | 34.15 | 14.94 | 19.81 | 75.72 | 52.97 |
| League Average | 88.28 | 41.17 | 37.74 | 54.57 | 29.75 | 28.67 | 34.56 | 17.36 | 23.27 | 74.70 | 53.37 |

It is worth noting that on average, Pallacanestro Reggiana attempts 30 threes per game (the 6th-most league-wide), yet it only shoots with ≈ 31.5% from the 3-point line (the second-least league-wide and leading only Udine, which is shooting with ≈ 29.3% from the 3-point line). Additionally, it only averages ≈ 21.6 free throw attempts per game (the 4th-least league-wide, tied with Napoli and leading only BC Roma and Udine with ≈ 19.2 and 18.9, respectively), converting them with FT% ≈ 70.6% (third-least league-wide and leading only Varese and Scafati, shooting with ≈ 70.5% and 65.5%, respectively, from the free throw line).

Last, a peculiar case is provided by Treviso, averaging ≈ 90.8 points per game (5th league-wide). This team scores from and shoots the most 2-pointers among all LBA teams (AVG P2S ≈ 47.8, tied with Bologna; AVG P2A ≈ 44.9), while scoring the less 3-pointers league-wide (≈ 22.7) and leading only Scafati in terms of average 3-pointers attempted (≈ 23.4). Additionally, it ranks second in terms of average points scored from free throws (≈ 20.3, trailing only Trieste) and first in average free throws attempted (≈ 28.3).

## Opponents

On average, opponents scored 86 points per game against Pallacanestro Reggiana, which therefore ranks as the 6th-best defense in terms of this statistic league-wide ([`02_avg_sc_lba_opp.png`](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)). As summarized in the table below ([`02_avg_sc_lba_opp_focus.csv`](tables_sc_reb_stocks/02_avg_sc_lba_opp_focus.csv)), opponents scored fewer points from two-pointers than Reggio did (≈ 33.8, the second-least league-wide and trailing only Napoli's ≈ 33.1), but more from three-pointers (≈ 31.3, the 4th-most in the league) and free throws (≈ 20.9, the third-most league-wide).

![Average scoring composition against each team](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 87.50 | 34.50 | 31.83 | 54.19 | 32.00 | 30.75 | 34.69 | 21.00 | 27.42 | 76.60 | 53.13 |
| Teams Faced | 88.04 | 41.75 | 38.42 | 54.30 | 29.00 | 28.47 | 34.02 | 17.29 | 23.19 | 74.45 | 52.88 |
| Teams Yet To Face | 89.50 | 41.06 | 37.03 | 55.35 | 32.00 | 28.75 | 36.98 | 16.44 | 22.19 | 73.95 | 55.44 |
| League Average | 88.28 | 41.17 | 37.74 | 54.49 | 29.75 | 28.67 | 34.61 | 17.36 | 23.27 | 74.49 | 53.37 |

Most notably, Pallacanestro Reggiana concedes the second-least 2-point attempts per game (≈ 31.4; only Napoli allows less, with ≈ 30.2), yet it allows its opponents the third-most 3-point attempts per game (≈ 30.7; only BC Roma and Treviso concede more, with ≈ 30.9 and 32.8, respectively). Additionally, it concedes the third-most free throw attempts per game (≈ 27.2; only BC Roma and Napoli concede more, with ≈ 27.9 and ≈ 31.3, respectively), and the third-highest free throw percentage (≈ 76.7%; only Maxima Roma and Napoli concede more, with ≈ 80.3% and ≈ 80.5%, respectively).

## Game-By-Game: Pallacanestro Reggiana

The barline plot ([`03_gbg_sc_team.png`](plots_sc_reb_stocks/03_gbg_sc_team.png)) and table below ([`03_gbg_sc_team.csv`](tables_sc_reb_stocks/03_gbg_sc_team.csv)) break down the game-by-game scoring composition of Pallacanestro Reggiana over the games it played so far in the season.

![Reggiana scoring by game](plots_sc_reb_stocks/03_gbg_sc_team.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 78 | 30 | 32 | 46.90 | 39 | 36 | 36.10 | 9 | 14 | 64.30 | 50.70 |
| 02 - Napoli | 93 | 26 | 29 | 44.80 | 39 | 32 | 40.60 | 28 | 38 | 73.70 | 53.30 |
| 03 - Tortona | 93 | 46 | 38 | 60.50 | 24 | 29 | 27.60 | 23 | 30 | 76.70 | 52.20 |
| 04 - Verona | 81 | 40 | 35 | 57.10 | 30 | 30 | 33.30 | 11 | 16 | 68.80 | 53.80 |
| 05 - Cantù | 81 | 36 | 41 | 43.90 | 33 | 28 | 39.30 | 12 | 18 | 66.70 | 50.00 |
| 06 - Treviso | 68 | 36 | 39 | 46.20 | 15 | 33 | 15.20 | 17 | 27 | 63.00 | 35.40 |
| 07 - Venezia | 78 | 54 | 42 | 64.30 | 12 | 30 | 13.30 | 12 | 15 | 80.00 | 45.80 |
| 08 - Varese | 84 | 48 | 38 | 63.20 | 24 | 24 | 33.30 | 12 | 19 | 63.20 | 58.10 |
| 09 - Trieste | 94 | 42 | 38 | 55.30 | 39 | 28 | 46.40 | 13 | 17 | 76.50 | 61.40 |
| 10 - Maxima Roma | 89 | 40 | 36 | 55.60 | 42 | 38 | 36.80 | 7 | 11 | 63.60 | 55.40 |
| 11 - Milano | 64 | 26 | 38 | 34.20 | 27 | 32 | 28.10 | 11 | 16 | 68.80 | 37.90 |
| 12 - Bologna | 78 | 34 | 42 | 40.50 | 33 | 29 | 37.90 | 11 | 21 | 52.40 | 47.20 |

The most efficient shooting performance of Pallacanestro Reggiana came against Trieste on Round 9 (eFG% Off ≈ 61.4%), following that against Varese on Round 8 (eFG% Off ≈ 58.1%, the second-most efficient). Interestingly, these two shooting performances came right after the two worst ones, which occurred on Round 6 (eFG% Off ≈ 35.4%) and 7 (eFG% Off ≈ 45.8%) against Treviso and Venezia, respectively. Over these four games, Pallacanestro Reggiana indeed scored increasingly more points (68, 78, 84, and 94); more in detail, over Rounds 7, 8, and 9, the number of points scored from 2-pointers kept decreasing (54, 48, and 42, respectively; first, second-, and 4th-best, respectively), while those scored from 3-pointers kept increasing (12, 24, and 39, respectively; worst, 6th, and best, respectively).

## Game By Game: Pallacanestro Reggiana Opponents

The barline plot ([`04_gbg_sc_team_opp.png`](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)) and table below ([`04_gbg_sc_opp.csv`](tables_sc_reb_stocks/04_gbg_sc_opp.csv)) break down the game-by-game scoring composition of the teams Pallacanestro Reggiana faced over the games it played so far in the season.

![Reggiana opponents’ scoring by game](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 83 | 24 | 22 | 54.55 | 36 | 38 | 31.58 | 23 | 27 | 85.19 | 50.00 |
| 02 - Napoli | 99 | 38 | 31 | 61.29 | 30 | 27 | 37.04 | 31 | 36 | 86.11 | 58.60 |
| 03 - Tortona | 86 | 40 | 40 | 50.00 | 30 | 25 | 40.00 | 16 | 22 | 72.73 | 53.80 |
| 04 - Verona | 94 | 38 | 29 | 65.52 | 33 | 33 | 33.33 | 23 | 29 | 79.31 | 57.30 |
| 05 - Cantù | 60 | 36 | 39 | 46.15 | 15 | 25 | 20.00 | 9 | 19 | 47.37 | 39.80 |
| 06 - Treviso | 81 | 28 | 35 | 40.00 | 30 | 30 | 33.33 | 23 | 30 | 76.67 | 44.60 |
| 07 - Venezia | 83 | 30 | 31 | 48.39 | 30 | 32 | 31.25 | 23 | 31 | 74.19 | 47.60 |
| 08 - Varese | 99 | 44 | 30 | 73.33 | 42 | 32 | 43.75 | 13 | 20 | 65.00 | 69.40 |
| 09 - Trieste | 89 | 26 | 26 | 50.00 | 36 | 34 | 35.29 | 27 | 31 | 87.10 | 51.70 |
| 10 - Maxima Roma | 90 | 44 | 39 | 56.41 | 18 | 25 | 24.00 | 28 | 40 | 70.00 | 48.40 |
| 11 - Milano | 79 | 30 | 29 | 51.72 | 27 | 26 | 34.62 | 22 | 23 | 95.65 | 51.80 |
| 12 - Bologna | 107 | 36 | 31 | 58.06 | 57 | 42 | 45.24 | 14 | 21 | 66.67 | 63.70 |

Between Round 5 and Round 8, Pallacanestro Reggiana conceded an increasingly higher eFG% (≈ 39.8%, ≈ 44.6%, ≈ 47.6%, and ≈ 69.4%, against Cantù, Treviso, Venezia, and Varese, respectively). Additionally, Varese and Napoli each scored 99 points, but in different ways: Varese scored 42 points from beyond the arc; Napoli scored 31 at the free throw line.

## LBA Leaders

The barline plot ([`05_avg_sc_lba_players_top10.png`](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)) and table below ([`05_avg_sc_lba_players_top10.csv`](tables_sc_reb_stocks/05_avg_sc_lba_players_top10.csv)) break down the scoring profiles of the league’s ten best scorers. Most notably, Treviso and Trieste feature two players each (DeWayne Russel and JP Macura for Treviso, Lajae Jones and Langston Galloway for Trieste).

![Scoring profiles of the league’s leading scorers](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)

| Player | Team | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Hunter Hale | Varese | 12 | 22.08 | 5.50 | 5.75 | 47.83 | 12.50 | 10.58 | 39.37 | 4.08 | 4.58 | 89.09 | 55.10 |
| Quincy Olivari | Trento | 12 | 19.33 | 5.17 | 5.42 | 47.69 | 10.00 | 8.92 | 37.38 | 4.17 | 5.17 | 80.65 | 52.91 |
| DeWayne Russell | Treviso | 12 | 19.00 | 9.67 | 9.58 | 50.43 | 4.50 | 5.08 | 29.51 | 4.83 | 5.50 | 87.88 | 48.30 |
| Raequan Battle | Udine | 12 | 18.50 | 7.33 | 6.58 | 55.70 | 7.50 | 7.50 | 33.33 | 3.67 | 4.08 | 89.80 | 52.66 |
| Lajae Jones | Trieste | 12 | 18.33 | 6.50 | 6.75 | 48.15 | 8.00 | 8.00 | 33.33 | 3.83 | 4.92 | 77.97 | 49.15 |
| Charlie Edward Moore | Scafati | 11 | 17.91 | 7.09 | 6.73 | 52.70 | 6.27 | 5.18 | 40.35 | 4.55 | 5.82 | 78.12 | 56.11 |
| Niccolò Mannion | BC Roma | 12 | 17.50 | 7.00 | 6.08 | 57.53 | 7.00 | 6.33 | 36.84 | 3.50 | 3.92 | 89.36 | 56.38 |
| JP Macura | Treviso | 10 | 17.20 | 7.60 | 7.30 | 52.05 | 6.60 | 6.60 | 33.33 | 3.00 | 3.80 | 78.95 | 51.08 |
| Colbey Ross | Trieste | 12 | 16.75 | 7.00 | 5.92 | 59.15 | 4.00 | 4.67 | 28.57 | 5.75 | 7.00 | 82.14 | 51.97 |
| Jaylen Barford | Reggio Emilia | 12 | 16.50 | 8.17 | 8.75 | 46.67 | 6.00 | 7.08 | 28.24 | 2.33 | 3.08 | 75.68 | 44.74 |

Quincy Olivari and Hunter Hale each average 12 points from three-pointers (the most league-wide) on ≈ 9.3 and ≈ 10.3 attempts per game, respectively (second-most and the most league-wide, respectively), helping them lead the league at ≈ 21.6 and ≈ 21.2 points per game, respectively. Notably, Olivari shoots with eFG% ≈ 57.7%, the third-highest among the 10 best LBA scorers and trailing only Jahmi'us Ramsey and Charlie Moore (which are shooting with eFG% ≈ 59.6% and ≈ 59.5%, respectively).

Other players rely more heavily on two-pointers. For instance, DeWayne Russell scores ≈ 9.8 of his ≈ 18.9 points per game (third-best LBA scorer) from two-pointers, on ≈ 9.1 two-point attempts per game (the second-most league-wide).

## Pallacanestro Reggiana Players

The barline plot ([`06_avg_sc_team_players.png`](plots_sc_reb_stocks/06_avg_sc_team_players.png)) and table below ([`06_avg_sc_team.csv`](tables_sc_reb_stocks/06_avg_sc_team.csv)) break down the scoring profiles of Pallacanestro Reggiana players. Jaylen Barford leads the players included in the analysis with 16 points per game (the 12th best LBA scorer), ahead of Riccardo Visconti at 11. These are the only two players of this subset currently averaging more than 10 points per game.

![Scoring profiles of Reggiana players](plots_sc_reb_stocks/06_avg_sc_team_players.png)

| Player | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Jaylen Barford | 12 | 16.50 | 8.17 | 8.75 | 46.67 | 6.00 | 7.08 | 28.24 | 2.33 | 3.08 | 75.68 | 44.74 |
| Troy Caupain | 6 | 12.50 | 5.00 | 5.50 | 45.45 | 5.50 | 5.50 | 33.33 | 2.00 | 2.67 | 75.00 | 47.73 |
| Riccardo Visconti | 12 | 9.92 | 3.33 | 2.92 | 57.14 | 4.25 | 4.50 | 31.48 | 2.33 | 2.75 | 84.85 | 51.12 |
| Rob Edwards | 8 | 8.00 | 3.50 | 4.50 | 38.89 | 2.62 | 3.00 | 29.17 | 1.88 | 2.38 | 78.95 | 40.83 |
| Jaime Echenique | 11 | 7.91 | 6.91 | 5.55 | 62.30 | 0.00 | 0.00 | 0.00 | 1.00 | 2.00 | 50.00 | 62.30 |
| Speedy Smith | 8 | 7.75 | 1.25 | 1.38 | 45.45 | 4.12 | 3.88 | 35.48 | 2.38 | 3.25 | 73.08 | 51.19 |
| Luca Severini | 11 | 7.55 | 1.64 | 1.36 | 60.00 | 5.18 | 4.45 | 38.78 | 0.73 | 1.18 | 61.54 | 58.59 |
| Derek Ogbeide | 11 | 6.91 | 5.09 | 4.36 | 58.33 | 0.00 | 0.00 | 0.00 | 1.82 | 3.00 | 60.61 | 58.33 |
| JT Thor | 12 | 6.42 | 4.17 | 4.17 | 50.00 | 1.75 | 2.67 | 21.88 | 0.50 | 1.00 | 50.00 | 43.29 |
| Lorenzo Uglietti | 12 | 5.67 | 2.83 | 2.83 | 50.00 | 2.00 | 1.42 | 47.06 | 0.83 | 1.50 | 55.56 | 56.86 |

Barford also leads in average points scored from two-pointers with ≈ 8.2, followed by Jaime Echenique with ≈ 7.8 (whose scoring is predominantly from two-pointers). The same goes for average two-pointers attempted (≈ 8.8 and ≈ 5.8, respectively).

Echenique records the highest percentage of two-pointers scored with ≈ 67.4%, followed by Luca Severini and Tomas Woldetensae (both tied at ≈ 66.7%); however, the latter two average a much lower number of two-pointers attempted (≈ 1.3 and ≈ 1.2, respectively).

Specifically, Severini has a substantially more three-point-oriented scoring profile, as he leads in average points scored from three-pointers (≈ 5.7), followed by Barford and Visconti (≈ 5.3 and 5, respectively). However, the highest percentage of three-pointers scored belongs to Lorenzo Uglietti with ≈ 54.5% (although on a limited average number of three-pointers attempted, with ≈ 1.2), followed by Severini and Visconti with ≈ 41.5% and ≈ 34.1%, respectively.


# Results: Rebounding Composition

## Teams

Pallacanestro Reggiana collects ≈ 35.8 rebounds per game, below the per-game average of both the teams already faced (≈ 37) and those yet to face (≈ 37.2) ([`07_avg_reb_lba_focus.csv`](tables_sc_reb_stocks/07_avg_reb_lba_focus.csv)). League-wide, it grabs the 5th-least rebounds per game, leading only Cantù, Tortona, Scafati, and Napoli (which average ≈ 35.4, 35, ≈ 34.1, and 33 rebounds per game, respectively) ([`07_avg_reb_lba.png`](plots_sc_reb_stocks/07_avg_reb_lba.png)).

![Average team rebounding composition](plots_sc_reb_stocks/07_avg_reb_lba.png)

| Team | AVG REB | AVG OREB | AVG DREB | REB% |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 36.17 | 12.83 | 23.33 | 30.86 |
| Teams Faced | 37.49 | 12.07 | 25.42 | 32.62 |
| Teams Yet To Face | 37.33 | 11.92 | 25.42 | 31.76 |
| League Average | 37.38 | 12.09 | 25.29 | 32.35 |

More in detail, Pallacanestro Reggiana collects ≈ 12.3 offensive rebounds (8th league-wide), and ≈ 23.4 defensive rebounds per game (the 4th-least league-wide and leading only Scafati, Varese, and Napoli, which average ≈ 23.3, ≈ 23.1, and ≈ 21.7 offensive rebounds per game, respectively). Additionally, it records REB% Off ≈ 30.7% (the 4th-lowest league-wide and leading only Scafati, Tortona, and Cantù, which record REB% Off = 30.6%, ≈ 29.4%, and ≈ 26.6%, respectively; notably, Tortona and Cantù are the only teams in the league with REB% Off < 30%).

Verona is by far the team with the highest REB% Off (≈ 40.7%) and the only LBA team recording REB% Off > 40%. Treviso records the second-highest REB% Off (35.9%, ≈ 4.8 percentage points lower than Verona). Consistently, Verona and Treviso average the most offensive rebounds per game (≈ 14.8 and 14, respectively).

## Opponents

On average, Pallacanestro Reggiana concedes ≈ 39.9 rebounds per game, above the per-game average of both the teams already faced (≈ 37.1) and those yet to face (≈ 36.4 ([`08_avg_reb_lba_opp_focus.csv`](tables_sc_reb_stocks/08_avg_reb_lba_opp_focus.csv)). The team is tied with Treviso for the highest number of rebounds conceded to the opponents league-wide ([`08_avg_reb_lba_opp.png`](plots_sc_reb_stocks/08_avg_reb_lba_opp.png)). More in detail, Pallacanestro Reggiana concedes 12 offensive rebounds (8th league-wide, tied with Maxima Roma), and ≈ 27.9 defensive rebounds per game (the most league-wide), along with REB% Off ≈ 33.9% (7th-highest league-wide).

![Average rebounding composition against each team](plots_sc_reb_stocks/08_avg_reb_lba_opp.png)

| Team | AVG REB | AVG OREB | AVG DREB | REB% |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 41.00 | 12.25 | 28.75 | 34.43 |
| Teams Faced | 37.27 | 12.34 | 24.93 | 32.62 |
| Teams Yet To Face | 36.61 | 11.03 | 25.58 | 30.22 |
| League Average | 37.38 | 12.09 | 25.29 | 32.28 |

Among LBA teams, Verona is the team conceding the lowest number of rebounds (≈ 32.3) and defensive rebounds (≈ 21.6) to the opponents, along with the third-lowest number of offensive rebounds (≈ 10.8, trailing only Udine and Scafati with ≈ 10.3 and ≈ 9.1, respectively). Udine and Scafati are indeed the teams conceding the lowest REB% Off to their respective opponents (≈ 28.9% and ≈ 28.1%, respectively), and the only ones conceding REB% Off < 30%.

## Game-By-Game: Pallacanestro Reggiana

The barline plot ([`09_gbg_reb_team.png`](plots_sc_reb_stocks/09_gbg_reb_team.png)) and table below ([`09_gbg_reb_team.csv`](tables_sc_reb_stocks/09_gbg_reb_team.csv)) break down the game-by-game scoring composition of Pallacanestro Reggiana over the games it played so far in the season.

![Reggiana rebounding by game](plots_sc_reb_stocks/09_gbg_reb_team.png)

| Opponent | REB | REB Ranking | OREB | OREB Ranking | DREB | DREB Off Ranking | REB% | REB% Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 34 | 8 | 11 | 7 | 23 | 8 | 26.83 | 10 |
| 02 - Napoli | 34 | 8 | 16 | 3 | 18 | 10 | 39.02 | 2 |
| 03 - Tortona | 39 | 2 | 8 | 12 | 31 | 1 | 19.51 | 12 |
| 04 - Verona | 24 | 12 | 9 | 10 | 15 | 12 | 25.71 | 11 |
| 05 - Cantù | 38 | 4 | 12 | 6 | 26 | 3 | 27.91 | 7 |
| 06 - Treviso | 53 | 1 | 22 | 1 | 31 | 1 | 42.31 | 1 |
| 07 - Venezia | 39 | 2 | 14 | 4 | 25 | 4 | 34.15 | 4 |
| 08 - Varese | 27 | 11 | 9 | 10 | 18 | 10 | 27.27 | 9 |
| 09 - Trieste | 34 | 8 | 10 | 9 | 24 | 6 | 28.57 | 5 |
| 10 - Maxima Roma | 36 | 7 | 11 | 7 | 25 | 4 | 27.50 | 8 |
| 11 - Milano | 38 | 4 | 14 | 4 | 24 | 6 | 28.57 | 5 |
| 12 - Bologna | 38 | 4 | 18 | 2 | 20 | 9 | 37.50 | 3 |

Consistent with league-wide findings, Pallacanestro Reggiana’s best and worst rebounding games came against Treviso (Round 6) and Verona (Round 4), respectively. On Round 6, Pallacanestro Reggiana collected 53 rebounds, including 22 offensive rebounds and 31 defensive rebounds, along with REB% Off ≈ 42.3%. Conversely, on Round 4, it secured just 24 total rebounds, including 9 offensive rebounds and 15 defensive rebounds, along with REB% Off ≈ 25.7% (the latter is the second-least season-long, leading only that against Tortona on Round 3, with ≈ 19.5%).

## Game-By-Game: Pallacanestro Reggiana Opponents

The barline plot ([`10_gbg_reb_team_opp.png`](plots_sc_reb_stocks/10_gbg_reb_team_opp.png)) and table below ([`10_gbg_reb_opp.csv`](tables_sc_reb_stocks/10_gbg_reb_opp.csv)) break down the game-by-game rebounding composition of the teams Pallacanestro Reggiana faced over the games it played so far in the season.

![Reggiana opponents’ rebounding by game](plots_sc_reb_stocks/10_gbg_reb_team_opp.png)

| Opponent | REB | REB Ranking | OREB | OREB Ranking | DREB | DREB Off Ranking | REB% | REB% Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 40 | 8 | 10 | 9 | 30 | 4 | 30.30 | 9 |
| 02 - Napoli | 37 | 10 | 12 | 6 | 25 | 10 | 40.00 | 4 |
| 03 - Tortona | 41 | 6 | 8 | 11 | 33 | 2 | 20.51 | 12 |
| 04 - Verona | 39 | 9 | 13 | 5 | 26 | 9 | 46.43 | 1 |
| 05 - Cantù | 49 | 1 | 18 | 1 | 31 | 3 | 40.91 | 3 |
| 06 - Treviso | 41 | 6 | 11 | 7 | 30 | 4 | 26.19 | 10 |
| 07 - Venezia | 42 | 4 | 15 | 4 | 27 | 8 | 37.50 | 6 |
| 08 - Varese | 34 | 12 | 10 | 9 | 24 | 12 | 35.71 | 7 |
| 09 - Trieste | 36 | 11 | 11 | 7 | 25 | 10 | 31.43 | 8 |
| 10 - Maxima Roma | 45 | 3 | 16 | 2 | 29 | 7 | 39.02 | 5 |
| 11 - Milano | 42 | 4 | 7 | 12 | 35 | 1 | 22.58 | 11 |
| 12 - Bologna | 46 | 2 | 16 | 2 | 30 | 4 | 44.44 | 2 |

Verona recovered 46.4% of its own misses against Reggiana. Conversely, Tortona recovered only 20.51% in Round 3, when each team recorded eight offensive rebounds.

## LBA Leaders

The barline plot ([`11_avg_reb_lba_players_top10.png`](plots_sc_reb_stocks/11_avg_reb_lba_players_top10.png)) and table below ([`11_avg_reb_lba_players_top10.csv`](tables_sc_reb_stocks/11_avg_reb_lba_players_top10.csv)) break down the rebounding profiles of the league’s ten best rebounders.

![Rebounding profiles of the league’s leading rebounders](plots_sc_reb_stocks/11_avg_reb_lba_players_top10.png)

| Player | Team | AVG REB | AVG OREB | AVG DREB |
| --- | --- | ---: | ---: | ---: |
| Mike Tobey | Verona | 9.64 | 3.91 | 5.73 |
| Lajae Jones | Trieste | 8.75 | 2.33 | 6.42 |
| Miro Bilan | Maxima Roma | 7.17 | 2.92 | 4.25 |
| Ze'Rik Onyema | Scafati | 7.11 | 2.00 | 5.11 |
| Brekkott Chapman | Treviso | 6.67 | 2.25 | 4.42 |
| Dominik Olejniczak | Tortona | 6.42 | 2.58 | 3.83 |
| Mouhamet Rassoul Diouf | Bologna | 6.33 | 2.33 | 4.00 |
| Skylar Spencer | Udine | 6.25 | 2.75 | 3.50 |
| Ismael Kamagate | Varese | 6.08 | 2.75 | 3.33 |
| Jordan Bayehe | Trento | 6.00 | 2.00 | 4.00 |

> ⚠️ Figures related to Ze'Rik Onyema (which moved from Scafati to Milano after Round 9) don't match those featured on the official LBA website. The reason is, `pbox_lba` discriminates between player’s performances for different clubs. By aggregating Onyema's rebounding data for both clubs, he collected 72 rebounds over 12 games (specifically, he collected 22 offensive rebounds and 50 defensive rebounds), therefore averaging 6 rebounds per game (10th league-wide), including ≈ 1.8 offensive rebounds and ≈ 4.2 defensive rebounds per game.

Mike Tobey and Lajae Jones lead the league by a long shot, averaging ≈ 10.4 and ≈ 9.1 rebounds per game, respectively. Most notably, Tobey (the only LBA player averaging more than 10 rebounds per game) also leads the league in offensive rebounds per game (≈ 4.2), followed by Skylar Spencer with ≈ 3.1 (which is the 4th-best LBA rebounder, averaging ≈ 6.6 rebounds per game).

As for Jones, he ranks first in terms of average defensive rebounds with ≈ 6.6, followed by Tobey with ≈ 6.2. Notably, Jones is also among the 10 best LBA scorers, ranking 5th.

## Pallacanestro Reggiana Players

The barline plot ([`12_avg_reb_team_players.png`](plots_sc_reb_stocks/12_avg_reb_team_players.png)) and table below ([`12_avg_reb_team.csv`](tables_sc_reb_stocks/12_avg_reb_team.csv)) break down the rebounding profiles of Pallacanestro Reggiana players. Derek Ogbeide leads the players included in the analysis with ≈ 5.9 rebounds per game (the 12th best LBA rebounders), ahead of JT Thor and Luca Severini at 4 and ≈ 3.8, respectively.

![Rebounding profiles of Reggiana players](plots_sc_reb_stocks/12_avg_reb_team_players.png)

| Player | AVG REB | AVG OREB | AVG DREB |
| --- | ---: | ---: | ---: |
| Derek Ogbeide | 5.55 | 1.73 | 3.82 |
| JT Thor | 4.25 | 1.67 | 2.58 |
| Luca Severini | 3.82 | 1.64 | 2.18 |
| Jaylen Barford | 3.75 | 0.83 | 2.92 |
| Troy Caupain | 3.67 | 1.00 | 2.67 |
| Jaime Echenique | 3.45 | 1.09 | 2.36 |
| Lorenzo Uglietti | 3.33 | 1.33 | 2.00 |
| Rob Edwards | 2.75 | 0.88 | 1.88 |
| Speedy Smith | 2.62 | 0.62 | 2.00 |
| Riccardo Visconti | 2.08 | 0.92 | 1.17 |

Ogbeide also leads the players included in the analysis in average defensive rebounds with ≈ 4.4, followed by Jaime Echenique (≈ 2.9) and Speedy Smith (2.8). Severini leads the players included in the analysis in average offensive rebounds with ≈ 1.8, followed by Ogbeide (1.5), Thor, and Lorenzo Uglietti (the latter two tied at ≈ 1.3).

Please note that the contribution of Echenique (one of the team's two centers, along with Ogbeide) to the team's rebounding performance has likely been hampered by a recent injury, forcing him to play limited minutes over the last few games (and miss Round 8's game against Varese altogether).


# Results: Steals and Blocks

## Teams

Pallacanestro Reggiana averages ≈ 10.9 stocks per game, above the per-game average of both the teams already faced (≈ 8.6) and those yet to face (≈ 9.2) ([`13_avg_stocks_lba_focus.csv`](tables_sc_reb_stocks/13_avg_stocks_lba_focus.csv)). League-wide, it averages the second-most stocks per game, trailing only Milano with ≈ 11.7 ([`13_avg_stocks_lba.png`](plots_sc_reb_stocks/13_avg_stocks_lba.png)).

![Average team stocks composition](plots_sc_reb_stocks/13_avg_stocks_lba.png)

| Team | AVG STOCKS | AVG STL | AVG BLK | TO Ratio |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 10.58 | 7.50 | 3.08 | 17.21 |
| Teams Faced | 9.03 | 6.51 | 2.51 | 16.80 |
| Teams Yet To Face | 8.69 | 6.56 | 2.14 | 17.69 |
| League Average | 9.06 | 6.58 | 2.48 | 17.00 |

Specifically, Pallacanestro Reggiana averages ≈ 7.9 steals (the second-most league-wide, trailing only Varese with 8) and 3 blocks per game (the 5th-most league-wide, tied with Cantù and trailing Trieste, Verona, Bologna, and Milano with ≈ 3.1, ≈ 3.3, ≈ 3.6, and ≈ 4.1, respectively).

Besides Milano and Pallacanestro Reggiana, the only other LBA team averaging more than 10 stocks per game is Varese (≈ 10.6).

On the other side, Tortona averages the least steals and blocks combined league-wide (≈ 5.2, ≈ 2.3 less than Maxima Roma, the second-worst team with ≈ 7.6). Specifically, it averages ≈ 3.9 steals per game (the least league-wide), and ≈ 1.3 blocks per game (the second-least in the league, leading only Maxima Roma with ≈ 0.9).

As for turnovers, Pallacanestro Reggiana records the 6th-highest average number of turnovers per game with ≈ 13.7 (along with the 7th-highest TO Ratio with ≈ 17.6). Trento records the most turnovers per game with ≈ 16.8 (along with the highest TO Ratio league-wide with ≈ 21.7, the only LBA team with TO Ratio > 20). To make up for its stocks-related struggles, Tortona records the lowest average number of turnovers per game with ≈ 10.3 (along with the lowest TO Ratio league-wide with 13.96, the only LBA team with TO Ratio < 14).

## Opponents

On average, Pallacanestro Reggiana concedes ≈ 8.9 stocks per game, above the per-game average of the teams yet to face (≈ 8.7) but below that of the teams already faced (≈ 9.1 ([`14_avg_stocks_lba_opp_focus.csv`](tables_sc_reb_stocks/14_avg_stocks_lba_opp_focus.csv)). The team is tied with Trieste for the 7th-lowest number of stocks conceded to the opponents league-wide ([`14_avg_stocks_lba_opp.png`](plots_sc_reb_stocks/14_avg_stocks_lba_opp.png)).

![Average stocks composition against each team](plots_sc_reb_stocks/14_avg_stocks_lba_opp.png)

| Team | AVG STOCKS | AVG STL | AVG BLK | TO Ratio |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 9.08 | 6.75 | 2.33 | 18.94 |
| Teams Faced | 8.85 | 6.48 | 2.38 | 16.84 |
| Teams Yet To Face | 9.89 | 6.94 | 2.94 | 16.91 |
| League Average | 9.06 | 6.58 | 2.48 | 16.99 |

More in detail, Pallacanestro Reggiana concedes ≈ 6.9 steals (the 6th-most in the league) and 2 blocks per game (the third-least league-wide, tied with Maxima Roma and trailing only Bologna and Venezia with ≈ 1.7 and ≈ 1.6, respectively). Compared to opponents' averages, it concedes less steals and more blocks per game.

Additionally, Pallacanestro Reggiana forces ≈ 15.1 opponents' turnovers per game, the second-most league-wide (trailing only Varese with ≈ 16.3), resulting in an opponents' TO Ratio ≈ 19.6 (the third-highest league-wide, trailing only Napoli and Varese with ≈ 19.9 and 20.9, respectively; notably, Varese is the only LBA team forcing an opponents' TO Ratio > 20).

## Game-By-Game: Pallacanestro Reggiana

The barline plot ([`15_gbg_stocks_team.png`](plots_sc_reb_stocks/15_gbg_stocks_team.png)) and table below ([`15_gbg_stocks_team.csv`](tables_sc_reb_stocks/15_gbg_stocks_team.csv)) break down the game-by-game stocks of Pallacanestro Reggiana over the games it played so far in the season.

![Reggiana stocks by game](plots_sc_reb_stocks/15_gbg_stocks_team.png)

| Opponent | STOCKS | STOCKS Ranking | STL | STL Ranking | BLK | BLK Ranking | TOV | TOV Ranking | TO Ratio | TO Ratio Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 11 | 4 | 10 | 4 | 1 | 10 | 19 | 1 | 23.13 | 1 |
| 02 - Napoli | 10 | 6 | 8 | 5 | 2 | 7 | 16 | 4 | 20.59 | 5 |
| 03 - Tortona | 11 | 4 | 6 | 7 | 5 | 1 | 5 | 12 | 6.48 | 12 |
| 04 - Verona | 8 | 11 | 6 | 7 | 2 | 7 | 14 | 7 | 18.17 | 7 |
| 05 - Cantù | 13 | 3 | 11 | 2 | 2 | 7 | 12 | 8 | 15.60 | 8 |
| 06 - Treviso | 9 | 8 | 4 | 11 | 5 | 1 | 15 | 6 | 19.51 | 6 |
| 07 - Venezia | 10 | 6 | 6 | 7 | 4 | 5 | 8 | 11 | 11.02 | 11 |
| 08 - Varese | 9 | 8 | 8 | 5 | 1 | 10 | 16 | 4 | 20.68 | 4 |
| 09 - Trieste | 17 | 1 | 12 | 1 | 5 | 1 | 18 | 2 | 22.09 | 3 |
| 10 - Maxima Roma | 4 | 12 | 3 | 12 | 1 | 10 | 10 | 9 | 12.85 | 9 |
| 11 - Milano | 16 | 2 | 11 | 2 | 5 | 1 | 18 | 2 | 22.21 | 2 |
| 12 - Bologna | 9 | 8 | 5 | 10 | 4 | 5 | 9 | 10 | 12.63 | 10 |

Pallacanestro Reggiana’s steals rose from four to six, eight, and finally 12 over Rounds 6 to 9. Its 12 steals and 5 blocks against Trieste both were the team's highest; however, it also committed 18 turnovers in that game (the team's second-highest, behind Round 1's 19 only). On the other side, on Round 3 (against Tortona), Pallacanestro Reggiana recorded just five turnovers, with a TO Ratio of just ≈ 6.5 (both season-lows). Furthermore, on Round 1 (against Trento), it managed to suffer no blocks (the only such instance so far).

## Game-By-Game: Pallacanestro Reggiana Opponents

The barline plot ([`16_gbg_stocks_team_opp.png`](plots_sc_reb_stocks/16_gbg_stocks_team_opp.png)) and table below ([`16_gbg_stocks_opp.csv`](tables_sc_reb_stocks/16_gbg_stocks_opp.csv)) break down the game-by-game stocks of the teams Pallacanestro Reggiana faced over the games it played so far in the season.

![Reggiana opponents’ stocks by game](plots_sc_reb_stocks/16_gbg_stocks_team_opp.png)

| Opponent | STOCKS | STOCKS Ranking | STL | STL Ranking | BLK | BLK Ranking | TOV | TOV Ranking | TO Ratio | TO Ratio Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01 - Trento | 9 | 7 | 9 | 1 | 0 | 12 | 21 | 1 | 25.34 | 3 |
| 02 - Napoli | 10 | 5 | 9 | 1 | 1 | 9 | 14 | 6 | 18.46 | 6 |
| 03 - Tortona | 5 | 12 | 4 | 11 | 1 | 9 | 14 | 6 | 17.35 | 7 |
| 04 - Verona | 7 | 9 | 4 | 11 | 3 | 3 | 11 | 9 | 15.12 | 9 |
| 05 - Cantù | 8 | 8 | 5 | 8 | 3 | 3 | 19 | 3 | 25.90 | 1 |
| 06 - Treviso | 11 | 3 | 8 | 5 | 3 | 3 | 11 | 9 | 14.07 | 10 |
| 07 - Venezia | 7 | 9 | 5 | 8 | 2 | 7 | 12 | 8 | 16.30 | 8 |
| 08 - Varese | 11 | 3 | 9 | 1 | 2 | 7 | 17 | 4 | 21.85 | 4 |
| 09 - Trieste | 12 | 1 | 9 | 1 | 3 | 3 | 17 | 4 | 21.35 | 5 |
| 10 - Maxima Roma | 7 | 9 | 6 | 7 | 1 | 9 | 10 | 11 | 13.23 | 11 |
| 11 - Milano | 12 | 1 | 8 | 5 | 4 | 2 | 20 | 2 | 25.60 | 2 |
| 12 - Bologna | 10 | 5 | 5 | 8 | 5 | 1 | 9 | 12 | 11.96 | 12 |

Trieste recorded 12 stocks against Pallacanestro Reggiana, compared with five for Tortona (the most and least, respectively). Interestingly, all nine of Trento’s stocks in the opening round were steals, as it did not block a single shot.

## LBA Leaders

The barline plot ([`17_avg_stocks_lba_players_top10.png`](plots_sc_reb_stocks/17_avg_stocks_lba_players_top10.png)) and table below ([`17_avg_stocks_lba_players_top10.csv`](tables_sc_reb_stocks/17_avg_stocks_lba_players_top10.csv)) break down the stocks profiles of the league’s ten best players for this statistic. Please note that ties at the ranking cutoff leave 12 players in the table.

![Stocks profiles of the league leaders](plots_sc_reb_stocks/17_avg_stocks_lba_players_top10.png)

| Player | Team | AVG STOCKS | AVG STL | AVG BLK | AVG TOV |
| --- | --- | ---: | ---: | ---: | ---: |
| Lajae Jones | Trieste | 3.33 | 2.00 | 1.33 | 1.33 |
| RJ Melendez | Verona | 2.27 | 1.45 | 0.82 | 1.82 |
| JP Macura | Treviso | 2.20 | 1.90 | 0.30 | 1.30 |
| Skylar Spencer | Udine | 1.92 | 0.67 | 1.25 | 1.25 |
| Charlie Edward Moore | Scafati | 1.91 | 1.91 | 0.00 | 4.18 |
| Ze'Rik Onyema | Scafati | 1.89 | 0.78 | 1.11 | 1.33 |
| Mouhamet Rassoul Diouf | Bologna | 1.83 | 1.00 | 0.83 | 1.17 |
| JT Thor | Reggio Emilia | 1.83 | 0.67 | 1.17 | 1.67 |
| David Duke | Varese | 1.83 | 1.58 | 0.25 | 2.92 |
| Erik Stevenson | BC Roma | 1.82 | 1.36 | 0.45 | 1.27 |

Lajae Jones leads the league with ≈ 3.4 stocks per game, split almost evenly between steals (≈ 1.8, the 4th-most league-wide) and blocks (≈ 1.7, leading the league). This further confirms his impact on both ends of the court, as he ranks among the 10 best LBA players in both points and rebounds per game. On top of that, Jones records just ≈ 1.2 turnovers per game, the second-least among stocks leaders (tied with Ze'Rik Onyema) and trailing only John Brown with 1.

A similar impact is provided by JP Macura and Charlie Moore, both ranking among the 10 best LBA scorers and averaging ≈ 2.4 ≈ 1.9 stocks per game, respectively. Most notably, Macura leads the league in steals per game with ≈ 2.1, while Moore averages the most turnovers per game league-wide with ≈ 4.6. The latter also recorded no blocks so far in the season, the only such player among stocks leaders.

Last, Ze'Rik Onyema (≈ 1.9 stocks per game, 6th league-wide and tied with JT Thor) and Skylar Spencer (≈ 1.8 stocks per game, 9th league-wide and tied with three other players) both rank among the 10 best LBA rebounders.

## Pallacanestro Reggiana Players

The barline plot ([`18_avg_stocks_team.png`](plots_sc_reb_stocks/18_avg_stocks_team.png)) and table below ([`18_avg_stocks_team.csv`](tables_sc_reb_stocks/18_avg_stocks_team.csv)) break down the stocks profiles of Pallacanestro Reggiana players. JT Thor leads the players included in the analysis with ≈ 1.9 stocks per game (the 6th-best LBA player in this statistical category, tied with Ze'Rik Onyema), including 1 block per game (6th league-wide and tied with other five players, among which there is his teammate Jaime Echenique).

![Stocks profiles of Reggiana players](plots_sc_reb_stocks/18_avg_stocks_team.png)

| Player | AVG STOCKS | AVG STL | AVG BLK | AVG TOV |
| --- | ---: | ---: | ---: | ---: |
| JT Thor | 1.83 | 0.67 | 1.17 | 1.67 |
| Luca Severini | 1.55 | 1.36 | 0.18 | 1.09 |
| Troy Caupain | 1.50 | 1.33 | 0.17 | 1.83 |
| Jaylen Barford | 1.17 | 1.00 | 0.17 | 1.42 |
| Jaime Echenique | 1.09 | 0.18 | 0.91 | 0.73 |
| Derek Ogbeide | 1.00 | 0.45 | 0.55 | 1.73 |
| Speedy Smith | 1.00 | 1.00 | 0.00 | 1.50 |
| Riccardo Visconti | 0.92 | 0.83 | 0.08 | 0.50 |
| Lorenzo Uglietti | 0.75 | 0.75 | 0.00 | 1.92 |
| Rob Edwards | 0.50 | 0.50 | 0.00 | 2.00 |

Speedy Smith leads the team in average steals per game with 1.4 (however, it is worth noting he played just five out of nine possible games because of multiple injuries). Notably, he is one out of the four Pallacanestro Reggiana players who recorded no blocks so far in the season (along with Riccardo Visconti, Lorenzo Uglietti, and Rob Edwards), consistent with the point-/scoring-guard roles of these players.
