# Assists, Turnovers, and Scoring

This analysis uses `BasketballAnalyzeR::scatterplot()` to investigate assists and turnovers (along with average points scored per game) across the 16 LBA teams. The analysis complements that presented in the [`02_sc_reb_stocks/`](../02_sc_reb_stocks/) directory, which focuses on points, rebounds, steals, and blocks.

## Contents

| File/Directory | Purpose |
|---|---|
| [`03_ast.R`](03_ast.R) | R script containing the complete analysis |
| [`plots_ast/`](plots_ast/) | 4 result PNG figures |
| [`tables_ast/`](tables_ast/) | 7 CSV result tables |

## Dependencies and Input Data

[`03_ast.R`](03_ast.R) requires `BasketballAnalyzeR` and `dplyr`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires the [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`tbox_lba_full.csv`](../00_data/tbox_lba_full.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), [`obox_lba_full.csv`](../00_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/pbox_lba.csv) data sets. See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Teams and Opponents:** plot average assists against average turnovers, and colour team labels by points per game; summarise those three rates and the assist-to-turnover ratio (`AST/TO`) for Pallacanestro Reggiana and the two opponent groups (teams already faced and teams yet to face).
- **Game-By-Game Comparison:** list points, assists, turnovers, and the assist-to-turnover ratio for Pallacanestro Reggiana and the opposing team in each fixture.
- **Player Comparison:** restrict the league-wide analysis to players with at least five appearances.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, the `teams_faced` vector, and the selected-team colour mapping. Please note that in the `teams_faced` vector, teams must be listed based on the order they were faced by the analyzed team according to the official LBA schedule.


# Results

## Teams

Pallacanestro Reggiana averages ≈ 17.8 assists (9th league-wide) and ≈ 13.7 turnovers per game (the 6th-most in the league), with an assist-to-turnover ratio of ≈ 1.30 (10th league-wide) ([`01_avg_ast_lba.png`](plots_ast/01_avg_ast_lba.png)). The teams it already faced averaged AST/TO ≈ 1.38, while those yet to face averaged AST/TO ≈ 1.53; both opponent groups averaged more assists and less turnovers ([`01_avg_ast_lba.csv`](tables_ast/01_avg_ast_lba.csv)).

![LBA team assists versus turnovers, coloured by points scored per game](plots_ast/01_avg_ast_lba.png)

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 83.33 | 17.78 | 13.67 | 1.30 |
| Teams Faced | 87.48 | 18.00 | 13.35 | 1.38 |
| Teams Yet To Face | 89.76 | 18.91 | 12.54 | 1.53 |

Surprisingly, three teams (BC Roma, Bologna, and Napoli) lead the league in assists per game, all tied with ≈ 21.2. BC Roma and Bologna also lead the league in points scored per game (≈ 99.9 and ≈ 97.8, respectively), with Napoli ranking 4th (scoring ≈ 92.4 points per game and trailing Trieste's ≈ 93.2). Additionally, Bologna averages the 2nd-least turnovers per game with ≈ 11.1 (only trailing Tortona's ≈ 10.3), recording the highest assist-to-turnover ratio league-wide (1.91). Instead, BC Roma and Napoli average ≈ 12.6 and 13 turnovers per game, respectively, recording AST/TO ≈ 1.69 (2nd-highest) and ≈ 1.63 (5th-highest), respectively.

Trieste also deserves a mention, as it averages ≈ 19.2 assists (5th-highest) and ≈ 11.4 turnovers (4th-least league-wide) per game, recording AST/TO ≈ 1.68 (3rd-highest league-wide). Interestingly, Varese averages a fairly high number of assists per game (≈ 20.3, the 4th-most league-wide), yet it records the 2nd-highest turnovers per game (≈ 15.6, only leading Trento's ≈ 16.8) and an AST/TO ≈ 1.31.

## Opponents

Opponents averaged ≈ 16.3 assists and ≈ 15.1 turnovers against Pallacanestro Reggiana, the third-least (trailing Udine and Milano with ≈ 16.2 and ≈ 15.8, respectively) and second-most league-wide (trailing only Varese's ≈ 16.3), respectively ([`02_avg_ast_lba_opp.png`](plots_ast/02_avg_ast_lba_opp.png)). Their AST/TO ≈ 1.08 was lower than what both opponent groups conceded ([`02_avg_ast_lba_opp.csv`](tables_ast/02_avg_ast_lba_opp.csv)). These data seem to suggest a good defensive profile for Pallacanestro Reggiana, which also allows its opponents the 6th-least points per game league-wide.

![Opponent assists versus turnovers, coloured by points allowed per game](plots_ast/02_avg_ast_lba_opp.png)

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 86.00 | 16.33 | 15.11 | 1.08 |
| Teams Faced | 88.64 | 18.43 | 12.73 | 1.50 |
| Teams Yet To Face | 87.57 | 18.50 | 13.22 | 1.41 |

Napoli also seems to perform well on the defensive end, conceding only ≈ 16.4 assists (4th-least league-wide) and forcing 15 turnovers per game (3rd-most in the league), with an opponents' AST/TO ≈ 1.10 (3rd-lowest league-wide, behind Milano's ≈ 1.08 and Reggio Emilia).

Interestingly, Udine concedes the 3rd-least assists per game, yet it only forces ≈ 12.2 turnovers per game (4th-least league-wide: only Venezia, Cantù, and Tortona force less with ≈ 11.3, ≈ 9.7, and ≈ 9.6, respectively). Similarly, Venezia concedes the 5th-least assists per game (≈ 17.6), yet it only forces the 3rd-least turnovers per game.

On the other side, Varese concedes the 6th-most assists per game (≈ 18.8, tied with Maxima Roma), but it forces the most turnovers per game league-wide. The same goes for Treviso, conceding the 3rd-most assists per game (≈ 20.2) but forcing ≈ 13.9 turnovers per game (5th-most league-wide).

Last, BC Roma concedes as many assists per game as it records (≈ 21.2).

## Game-By-Game: Pallacanestro Reggiana

Round 3 against Tortona combined Pallacanestro Reggiana’s highest assist (24) with its fewest turnovers (5), giving AST/TO ≈ 4.80. By contrast, its 20 assists in the season-opening game against Trento came with 19 turnovers, the most so far in the season.

In terms of assists, Pallacanestro Reggiana’s worst performance came on Round 7 against Venezia, with 13 assists only. Interestingly, the same game marked the 2nd-best performance in terms of turnovers (8) and AST/TO (≈ 1.63).

It is worth noting that over the last three games, the number of points scored and assists recorded kept increasing, but so did that of turnovers, resulting in a decreasing AST/TO ([`03_gbg_ast_team.csv`](tables_ast/03_gbg_ast_team.csv)). 

| Opponent | PTS | AST | TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: |
| 1 - Trento | 78 | 20 | 19 | 1.05 |
| 2 - Napoli | 93 | 15 | 16 | 0.94 |
| 3 - Tortona | 93 | 24 | 5 | 4.80 |
| 4 - Verona | 81 | 19 | 14 | 1.36 |
| 5 - Cantù | 81 | 19 | 12 | 1.58 |
| 6 - Treviso | 68 | 14 | 15 | 0.93 |
| 7 - Venezia | 78 | 13 | 8 | 1.62 |
| 8 - Varese | 84 | 17 | 16 | 1.06 |
| 9 - Trieste | 94 | 19 | 18 | 1.06 |

## Game-By-Game: Pallacanestro Reggiana Opponents

On Round 8 against Varese, Pallacanestro Reggiana conceded the most points (99, tied with Napoli on Round 2) and assists (24) and the 2nd-highest AST/TO (≈ 1.41, only behind that conceded on Round 4 against Verona, with ≈ 1.91), yet it forced the 3rd-most turnovers (17, tied with Trieste on Rounds 9).

The best defensive performance came on Round 5 against Cantù, to which it conceded 60 points (the least so far in the season) and 12 assists (2nd-least, only behind Tortona's 10 assists on Round 3), forcing 19 turnovers (2nd-most, behind Trento's 21 on Round 1) and a season-low AST/TO ≈ 0.63 ([`04_gbg_ast_team_opp.csv`](tables_ast/04_gbg_ast_team_opp.csv)).

| Opponent | PTS | AST | TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: |
| 1 - Trento | 83 | 16 | 21 | 0.76 |
| 2 - Napoli | 99 | 18 | 14 | 1.29 |
| 3 - Tortona | 86 | 10 | 14 | 0.71 |
| 4 - Verona | 94 | 21 | 11 | 1.91 |
| 5 - Cantù | 60 | 12 | 19 | 0.63 |
| 6 - Treviso | 81 | 13 | 11 | 1.18 |
| 7 - Venezia | 83 | 13 | 12 | 1.08 |
| 8 - Varese | 99 | 24 | 17 | 1.41 |
| 9 - Trieste | 89 | 20 | 17 | 1.18 |

## LBA Leaders

The chart below visualizes assists against turnovers for players who played at least five games so far in the season ([`03_avg_ast_lba_players.png`](plots_ast/03_avg_ast_lba_players.png)). Players' names are color-coded based on the average number of points scored per game, and Pallacanestro Reggiana players are highlighted.

![LBA player assists versus turnovers, with Reggiana players highlighted](plots_ast/03_avg_ast_lba_players.png)

Three out of the 10 best LBA assistmen are among the 10 best scorers league-wide as well. These players are DeWayne Russel (3rd, ≈ 18.9 PPG), Nico Mannion (7th, ≈ 17.7 PPG), and Charlie Moore (10th, ≈ 16.6 PPG), with per-game assists averages of ≈ 5.7 (10th), ≈ 7.3 (2nd) and 6 (7th, tied with Alessandro Cappelletti), respectively. Additionally, Colbey Ross and Marcus Carr (the best and third-best assistmen league-wide, respectively, averaging ≈ 7.4 and 6.5 assists per game) sit right outside the top-10, being the 11th- and 14th-best scorers league-wide, respectively (averaging ≈ 16.6 and ≈ 15.9 points per game) ([`05_avg_ast_lba_players_top10.csv`](tables_ast/05_avg_ast_lba_players_top10.csv)).

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Colbey Ross | Trieste | 9 | 16.56 | 7.44 | 2.67 | 2.79 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 7.33 | 2.56 | 2.87 |
| Marcus Carr | Bologna | 8 | 15.88 | 6.50 | 1.75 | 3.71 |
| Xavier Moon | Maxima Roma | 8 | 11.50 | 6.50 | 2.25 | 2.89 |
| Speedy Smith | Reggio Emilia | 5 | 7.00 | 6.20 | 0.80 | 7.75 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6.00 | 4.62 | 1.30 |
| Alessandro Cappelletti | Treviso | 9 | 14.33 | 6.00 | 2.56 | 2.35 |
| Zan Sisko | Udine | 7 | 8.86 | 5.86 | 2.00 | 2.93 |
| DeWayne Russell | Treviso | 9 | 18.89 | 5.67 | 2.44 | 2.32 |

Some of the best LBA assistmen average some of the most turnovers league-wide as well. Examples include Charlie Moore (≈ 4.6, the most league-wide), Darius Brown (averaging 4, the 3rd-most league-wide), Colbey Ross (≈ 2.7, the 8th-most league-wide and tied with Federico Zampini), and Nico Mannion (≈ 2.6, the 9th-most league-wide and tied with Alessandro Cappelletti ([`06_avg_tov_lba_players_top10.csv`](tables_ast/06_avg_tov_lba_players_top10.csv)).

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6.00 | 4.62 | 1.30 |
| Charles Brown | Trento | 9 | 11.33 | 2.67 | 4.00 | 0.67 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Hunter Hale | Varese | 9 | 21.22 | 4.22 | 3.00 | 1.41 |
| Savion Flagg | Cantù | 9 | 14.33 | 2.78 | 2.78 | 1.00 |
| David Duke | Varese | 9 | 12.89 | 4.44 | 2.78 | 1.60 |
| Andrew Andrews | Verona | 8 | 11.00 | 4.62 | 2.75 | 1.68 |
| Colbey Ross | Trieste | 9 | 16.56 | 7.44 | 2.67 | 2.79 |
| Federico Zampini | Verona | 9 | 12.11 | 4.67 | 2.67 | 1.75 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 7.33 | 2.56 | 2.87 |
| Alessandro Cappelletti | Treviso | 9 | 14.33 | 6.00 | 2.56 | 2.35 |

The zoomed chart below ([`04_avg_ast_lba_players_zoom.png`](plots_ast/04_avg_ast_lba_players_zoom.png)) isolates players averaging 4–8 assists and no more than 2.5 turnovers per game (i.e., the bottom-right quadrant of the chart above).

![Player assists versus turnovers: zoomed view](plots_ast/04_avg_ast_lba_players_zoom.png)

## Pallacanestro Reggiana Players

Speedy Smith leads Pallacanestro Reggiana in assists per game with 6.2 (the 5th-most league-wide). Additionally, he averages the least turnovers per game (0.8) among the 10 best LBA assistmen, and the 2nd-least among this subset of Pallacanestro Reggiana players (tied with Tomas Woldetensae and trailing only Riccardo Visconti's ≈ 0.6) ([`07_avg_ast_tov_team_players.csv`](tables_ast/07_avg_ast_tov_team_players.csv)).

| Player | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: | ---: |
| Speedy Smith | 5 | 7.00 | 6.20 | 0.80 | 7.75 |
| Lorenzo Uglietti | 9 | 5.89 | 3.67 | 2.11 | 1.74 |
| Rob Edwards | 8 | 8.00 | 2.38 | 2.00 | 1.19 |
| Jaylen Barford | 9 | 16.00 | 1.56 | 1.44 | 1.08 |
| Luca Severini | 9 | 8.33 | 1.33 | 1.00 | 1.33 |
| Riccardo Visconti | 9 | 11.00 | 1.33 | 0.56 | 2.40 |
| JT Thor | 9 | 6.33 | 0.67 | 2.00 | 0.33 |
| Jaime Echenique | 8 | 8.75 | 0.62 | 0.88 | 0.71 |
| Derek Ogbeide | 8 | 7.25 | 0.50 | 1.38 | 0.36 |
| Tomas Woldetensae | 5 | 2.80 | 0.40 | 0.80 | 0.50 |
