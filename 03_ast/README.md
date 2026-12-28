# Assists, Turnovers, and Scoring

This analysis uses `BasketballAnalyzeR::scatterplot()` to investigate assists and turnovers (along with average points scored per game) across the 16 LBA teams. The analysis complements that presented in the [`02_sc_reb_stocks/`](../02_sc_reb_stocks/) directory, which focuses on points, rebounds, steals, and blocks.

## Contents

| File/Directory | Purpose |
|---|---|
| [`03_ast.R`](03_ast.R) | R script containing the complete analysis |
| [`plots_ast/`](plots_ast/) | 4 result PNG figures |
| [`tables_ast/`](tables_ast/) | 7 CSV result tables |

## Dependencies and Input Data

The `03_ast.R` script requires `BasketballAnalyzeR` and `dplyr`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv), [`tbox_lba_full.csv`](../00_data/tables_data/tbox_lba_full.csv), [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), [`obox_lba_full.csv`](../00_data/tables_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Teams and Opponents:** plot average assists against average turnovers, and colour team labels by points per game; summarise those three rates and the assist-to-turnover ratio (`AST/TO`) for Pallacanestro Reggiana, the two opponent groups (teams already faced and teams yet to face), and league-wide.
- **Game-By-Game Comparison:** list points, assists, turnovers, and the assist-to-turnover ratio for Pallacanestro Reggiana and the opposing team in each fixture.
- **Player Comparison:** restrict the league-wide analysis to players with at least 150 minutes played.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed` and `team_analyzed_title`.


# Results

## Teams

Pallacanestro Reggiana averages 17.5 assists (the 6th-least league-wide) and ≈ 13.3 turnovers per game (9th in the league), with an assist-to-turnover ratio of ≈ 1.31 (the 6th-lowest league-wide). Compared to the league averages, Pallacanestro Reggiana records less assists per game and a lower assist-to-turnover ratio, and slightly more turnovers per game ([`01_avg_ast_lba.csv`](tables_ast/01_avg_ast_lba.csv)).

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 81.75 | 17.50 | 13.33 | 1.31 |
| Teams Faced | 89.26 | 18.47 | 13.06 | 1.43 |
| Teams Yet To Face | 86.53 | 17.94 | 13.81 | 1.30 |
| League Average | 88.28 | 18.31 | 13.22 | 1.40 |

Bologna leads the league in assists per game (≈ 21.3), followed by Napoli and Varese (recording 20.5 and ≈ 20.2 assists per game, respectively); these are the only teams averaging more than 20 assists per game in the league. Bologna also leads the league in points scored per game (≈ 98.1) while averaging the 4th-least turnovers per game (≈ 11.9) and the highest assist-to-turnover ratio league-wide (≈ 1.79). Generally speaking, it seems that teams recording the most assists per game also score the most points per game ([`01_avg_ast_lba.png`](plots_ast/01_avg_ast_lba.png)).

![LBA team assists versus turnovers, coloured by points scored per game](plots_ast/01_avg_ast_lba.png)

In contrast with Bologna, Napoli and Varese record ≈ 13.8 and ≈ 15.8 turnovers per game, respectively (the 6th-most and the most in the league), resulting in an assist-to-turnover ratio of ≈ 1.49 and ≈ 1.28, respectively (the 5th-highest and the 5th-lowest league-wide). Please note that Varese is tied with Trento for the most turnovers per game.

Interestingly, Tortona averages the least assists per game (≈ 16.4, tied with Venezia), yet it only records 11 turnovers per game (the least in the league), resulting in an assist-to-turnover ratio of ≈ 1.49 (the 4th-highest league-wide).

## Opponents

Opponents averaged ≈ 17.1 assists and ≈ 14.6 turnovers against Pallacanestro Reggiana (the 5th-least and 4th-most league-wide, respectively), with AST/TO ≈ 1.17 (the 4th-lowest in the league). These data seem to suggest a good defensive profile for Pallacanestro Reggiana, which also allows its opponents the 7th-least points per game league-wide ([`02_avg_ast_lba_opp.csv`](tables_ast/02_avg_ast_lba_opp.csv)).

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 87.50 | 17.08 | 14.58 | 1.17 |
| Teams Faced | 88.04 | 18.18 | 13.13 | 1.42 |
| Teams Yet To Face | 89.50 | 19.22 | 13.11 | 1.47 |
| League Average | 88.28 | 18.31 | 13.22 | 1.42 |

Milano seems to be the best-performing team defensively, conceding the least points (≈ 80.3) and assists per game (≈ 15.8) while forcing the third-most turnovers per game in the league (≈ 14.8). Napoli also seems to perform well on the defensive end, conceding only ≈ 16.3 assists (the third-least league-wide) and forcing ≈ 15.3 turnovers per game (the second-most in the league), resulting in the lowest opponents' AST/TO league-wide (≈ 1.07). Generally speaking, it seems that teams conceding the least assists per game also suffer the least points per game, similar to what observed at team-level ([`02_avg_ast_lba_opp.png`](plots_ast/02_avg_ast_lba_opp.png)). 

![Opponent assists versus turnovers, coloured by points allowed per game](plots_ast/02_avg_ast_lba_opp.png)

## Game-By-Game: Pallacanestro Reggiana

Round 3 against Tortona combined Pallacanestro Reggiana’s most assists (24) with its fewest turnovers (5) in a single game, giving AST/TO ≈ 4.80. By contrast, its 20 assists in the season-opening game against Trento came with 19 turnovers, the most so far in the season.

In terms of assists, Pallacanestro Reggiana’s worst performance came on Round 7 against Venezia, with 13 assists only; interestingly, the same game marked the 2nd-best performance in terms of turnovers (8). The lowest assist-to-turnover ratio was recorded against Milano on Round 11 (AST/TO ≈ 0.78); in the same game, Pallacanestro Reggiana only scored 64 points, a season-low ([`03_gbg_ast_team.csv`](tables_ast/03_gbg_ast_team.csv)).

| Opponent | PTS | AST | TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: |
| 01 - Trento | 78 | 20 | 19 | 1.05 |
| 02 - Napoli | 93 | 15 | 16 | 0.94 |
| 03 - Tortona | 93 | 24 | 5 | 4.80 |
| 04 - Verona | 81 | 19 | 14 | 1.36 |
| 05 - Cantù | 81 | 19 | 12 | 1.58 |
| 06 - Treviso | 68 | 14 | 15 | 0.93 |
| 07 - Venezia | 78 | 13 | 8 | 1.62 |
| 08 - Varese | 84 | 17 | 16 | 1.06 |
| 09 - Trieste | 94 | 19 | 18 | 1.06 |
| 10 - Maxima Roma | 89 | 20 | 10 | 2.00 |
| 11 - Milano | 64 | 14 | 18 | 0.78 |
| 12 - Bologna | 78 | 16 | 9 | 1.78 |

## Game-By-Game: Pallacanestro Reggiana Opponents

On Round 12 against Bologna, Pallacanestro Reggiana conceded the most points (107) and assists (28), the least turnovers (9), and the highest assist-to-turnover ratio (AST/TO ≈ 3.11). The latter is by far the highest AST/TO recorded by Pallacanestro Reggiana's opponents so far in the season, with the second-highest being that recorded by Verona on Round 4 (AST/TO ≈ 1.91).

The best defensive performance came on Round 5 against Cantù, to which it conceded 60 points (the least so far in the season) and 12 assists (the second-least, only behind Tortona's 10 assists on Round 3), forcing 19 turnovers (the third-most, behind Trento's 21 on Round 1 and Milano's 20 on Round 11) and a season-low AST/TO ≈ 0.63 ([`04_gbg_ast_team_opp.csv`](tables_ast/04_gbg_ast_team_opp.csv)).

| Opponent | PTS | AST | TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: |
| 01 - Trento | 83 | 16 | 21 | 0.76 |
| 02 - Napoli | 99 | 18 | 14 | 1.29 |
| 03 - Tortona | 86 | 10 | 14 | 0.71 |
| 04 - Verona | 94 | 21 | 11 | 1.91 |
| 05 - Cantù | 60 | 12 | 19 | 0.63 |
| 06 - Treviso | 81 | 13 | 11 | 1.18 |
| 07 - Venezia | 83 | 13 | 12 | 1.08 |
| 08 - Varese | 99 | 24 | 17 | 1.41 |
| 09 - Trieste | 89 | 20 | 17 | 1.18 |
| 10 - Maxima Roma | 90 | 14 | 10 | 1.40 |
| 11 - Milano | 79 | 16 | 20 | 0.80 |
| 12 - Bologna | 107 | 28 | 9 | 3.11 |

## LBA Leaders

The chart below visualizes assists against turnovers for players with at least 150 played so far in the season ([`03_avg_ast_lba_players.png`](plots_ast/03_avg_ast_lba_players.png)). Players' names are color-coded based on the average number of points scored per game, and Pallacanestro Reggiana players are highlighted.

![LBA player assists versus turnovers, with Reggiana players highlighted](plots_ast/03_avg_ast_lba_players.png)

Four out of the 10 best LBA assistmen are among the 10 best scorers league-wide as well. These players are DeWayne Russell (3rd, 19 PPG), Charlie Moore (6th, ≈ 17.9 PPG), Nico Mannion (7th, 17.5 PPG), and Colbey Ross (9th, ≈ 16.8 PPG), with per-game assists averages of ≈ 6.3 (6th), ≈ 6.6 (3rd), ≈ 6.4 (5th), and ≈ 7.7 (the most league-wide), respectively. Additionally, Alessandro Cappelletti and Marcus Carr (the second-best and 4th-best assistmen league-wide, respectively, averaging ≈ 6.9 and 6.5 assists per game) sit right outside the top-10, being the 13th- and 12th-best scorers league-wide, respectively (averaging ≈ 15.6 and ≈ 15.9 points per game) ([`05_avg_ast_lba_players_top10.csv`](tables_ast/05_avg_ast_lba_players_top10.csv)).

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Colbey Ross | Trieste | 12 | 16.75 | 7.67 | 2.58 | 2.97 |
| Alessandro Cappelletti | Treviso | 11 | 15.64 | 6.91 | 2.82 | 2.45 |
| Charlie Edward Moore | Scafati | 11 | 17.91 | 6.64 | 4.18 | 1.59 |
| Marcus Carr | Bologna | 8 | 15.88 | 6.50 | 1.75 | 3.71 |
| Niccolò Mannion | BC Roma | 12 | 17.50 | 6.42 | 2.67 | 2.41 |
| DeWayne Russell | Treviso | 12 | 19.00 | 6.25 | 2.25 | 2.78 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Xavier Moon | Maxima Roma | 11 | 11.45 | 5.91 | 2.45 | 2.41 |
| Zan Sisko | Udine | 7 | 8.86 | 5.86 | 2.00 | 2.93 |
| Prentiss Hubb | Tortona | 12 | 11.08 | 5.83 | 2.17 | 2.69 |

Some of the best LBA assistmen average some of the most turnovers league-wide as well. Examples include Charlie Moore (≈ 4.2, the most league-wide), Darius Brown (≈ 3.3, the 3rd-most league-wide), Alessandro Cappelletti (≈ 2.8), Nico Mannion (≈ 2.7, the 7th-most league-wide and tied with Savion Flagg), and Colbey Ross (≈ 2.6, the 9th-most league-wide and tied with Marco Spissu)([`06_avg_tov_lba_players_top10.csv`](tables_ast/06_avg_tov_lba_players_top10.csv)).

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Charlie Edward Moore | Scafati | 11 | 17.91 | 6.64 | 4.18 | 1.59 |
| Charles Brown | Trento | 12 | 14.67 | 3.58 | 4.00 | 0.90 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Hunter Hale | Varese | 12 | 22.08 | 3.75 | 3.17 | 1.18 |
| David Duke | Varese | 12 | 14.75 | 4.17 | 2.92 | 1.43 |
| Alessandro Cappelletti | Treviso | 11 | 15.64 | 6.91 | 2.82 | 2.45 |
| Niccolò Mannion | BC Roma | 12 | 17.50 | 6.42 | 2.67 | 2.41 |
| Savion Flagg | Cantù | 12 | 12.17 | 3.08 | 2.67 | 1.16 |
| Marco Spissu | Napoli | 12 | 11.17 | 5.67 | 2.58 | 2.19 |
| Colbey Ross | Trieste | 12 | 16.75 | 7.67 | 2.58 | 2.97 |

The zoomed chart below ([`04_avg_ast_lba_players_zoom.png`](plots_ast/04_avg_ast_lba_players_zoom.png)) isolates players averaging 4–8 assists and no more than 2.5 turnovers per game (i.e., the bottom-right quadrant of the chart above).

![Player assists versus turnovers: zoomed view](plots_ast/04_avg_ast_lba_players_zoom.png)

## Pallacanestro Reggiana Players

Speedy Smith leads Pallacanestro Reggiana in assists per game with ≈ 5.4, followed by Troy Caupain with ≈ 4.7 (the 12th-most and 15th-most league-wide, respectively). Smith also records the 7th-highest assist-to-turnover ratio in the league, with AST/TO ≈ 3.58 ([`07_avg_ast_tov_team_players.csv`](tables_ast/07_avg_ast_tov_team_players.csv)).

| Player | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: | ---: |
| Speedy Smith | 8 | 7.75 | 5.38 | 1.50 | 3.58 |
| Troy Caupain | 6 | 12.50 | 4.67 | 1.83 | 2.55 |
| Lorenzo Uglietti | 12 | 5.67 | 3.50 | 1.92 | 1.83 |
| Rob Edwards | 8 | 8.00 | 2.38 | 2.00 | 1.19 |
| Jaylen Barford | 12 | 16.50 | 1.67 | 1.42 | 1.18 |
| Luca Severini | 11 | 7.55 | 1.36 | 1.09 | 1.25 |
| Riccardo Visconti | 12 | 9.92 | 1.08 | 0.50 | 2.17 |
| Jaime Echenique | 11 | 7.91 | 0.64 | 0.73 | 0.88 |
| JT Thor | 12 | 6.42 | 0.58 | 1.67 | 0.35 |
| Derek Ogbeide | 11 | 6.91 | 0.55 | 1.73 | 0.32 |
