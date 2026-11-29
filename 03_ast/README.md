# Assists, Turnovers, and Scoring

This analysis uses `BasketballAnalyzeR::scatterplot()` to compare how often teams and players record assists and turnovers. It adds points per game as a third variable and uses game-level tables to show how Reggiana and its opponents varied from round to round.

## Contents

| File/Directory | Purpose |
|---|---|
| [`03_ast.R`](03_ast.R) | R script containing the complete analysis |
| [`plots_ast/`](plots_ast/) | 4 result PNG figures |
| [`tables_ast/`](tables_ast/) | 7 CSV result tables |

## Dependencies and Input Data

[`03_ast.R`](03_ast.R) requires `BasketballAnalyzeR` and `dplyr`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), [`tbox_lba_full.csv`](../00_data/tbox_lba_full.csv), [`obox_lba_full.csv`](../00_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/pbox_lba.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Teams and opponents:** Plot average assists against average turnovers and colour labels by points per game. Summarise those three rates and the assist-to-turnover ratio (`AST/TO`) for Reggiana and the two opponent groups.
- **Game-by-game comparison:** List points, assists, turnovers, and the assist-to-turnover ratio for Reggiana and the opposing team in each fixture.
- **Player comparison:** Restrict the league-wide scatter plot and leaderboards to players with at least five appearances. The zoomed chart focuses on 4–8 assists and 0–2.5 turnovers per game.

<details>
<summary>Original script comments, by workflow step</summary>

<details>
<summary>Introduction (lines 1–3)</summary>

[View in the R script](03_ast.R#L1-L3). The excerpts omit executable lines.

```text
# This script leverages the BasketballAnalyzeR::scatterplot() function to
# investigate the assist performance of all teams competing in the 2026/2027
# Lega Basket Serie A (LBA) regular season by means of scatter plots.
```

</details>

<details>
<summary>Setup (lines 6–54)</summary>

[View in the R script](03_ast.R#L6-L54). The excerpts omit executable lines.

```text
# Setup ########################################################################

# Load the required packages

# Load the required data sets (replace these paths with real ones)

# Define a character vector storing the name of the team of interest

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in tables' titles

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the 2026/2027 LBA regular season

# N.B. Teams must be listed based on the (chronological) order they were faced
# by the analyzed team.

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest

# Initialize an empty list to store all plots

# Initialize an empty list to store all tables

# Define a custom palette to color code labels based on the average points
# scored per game

# Output: scatter plots (replace these paths with real ones)

# Output: tables (replace these paths with real ones)
```

</details>

<details>
<summary>1. AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME OF LBA TEAMS (lines 65–185)</summary>

[View in the R script](03_ast.R#L65-L185). The excerpts omit executable lines.

```text
# 1. AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME OF LBA TEAMS ##############

# Define a function to rank LBA teams based on average points, assists and
# turnovers per game, as well as on the assist-to-turnover ratio

# Select variables to be featured in the scatter plots

# Define a function to create a scatter plot investigating the relationship
# between average assists and turnovers per game of all LBA teams, and color
# code labels based on the average points scored per game

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced

# Pallacanestro Reggiana averages ≈ 17.8 assists (9th league-wide) and ≈ 13.7
# turnovers (6th-most league-wide) per game, with AST/TO ≈ 1.30 (10th).
# Surprisingly, three teams (BC Roma, Bologna, and Napoli) lead the league in
# assists per game, all tied with ≈ 21.2.
# BC Roma and Bologna also lead the league in points scored per game with ≈ 99.9
# and ≈ 97.8, respectively, with Napoli ranking 4th with ≈ 92.4 (trailing
# Trieste's ≈ 93.2).
# Additionally, Bologna averages the 2nd-least turnovers per game with ≈ 11.1
# (only trailing Tortona's ≈ 10.3), recording the highest assist-to-turnover
# ratio league-wide (1.91).
# Instead, BC Roma and Napoli average ≈ 12.6 and 13 turnovers per game,
# respectively, recording AST/TO ≈ 1.69 (2nd-highest) and ≈ 1.63 (5th-highest),
# respectively.
# Trieste also deserves a mention, as it averages ≈ 19.2 assists (5th-highest)
# and ≈ 11.4 turnovers (4th-least league-wide) per game, recording AST/TO ≈ 1.68
# (3rd-highest league-wide).
# Interestingly, Varese averages a fair number of assists per game (≈ 20.3, the
# 4th-most league-wide), yet it records the 2nd-highest turnovers per game
# (≈ 15.6, only leading Trento's ≈ 16.8) and an AST/TO ≈ 1.31.

# As for opponents' statistics, Pallacanestro Reggiana concedes ≈ 16.3 assists
# (3rd-least league-wide, trailing only Udine and Milano with ≈ 16.2 and ≈ 15.8,
# respectively) and forces ≈ 15.1 turnovers per game (2nd-most in the league,
# trailing only Varese's and ≈ 16.3), with an opponents' AST/TO ≈ 1.08 (the
# lowest league-wide), painting a good defensive profile (furthermore, it
# concedes 86 points per game, the 6th-least in the league).
# Napoli is also performing well, conceding only ≈ 16.4 assists (4th-least
# league-wide) and forcing 15 turnovers per game (3rd-most in the league), with
# an opponents' AST/TO ≈ 1.10 (3rd-lowest league-wide, behind Milano's ≈ 1.08
# and Reggio Emilia).
# Interestingly, Udine concedes the 3rd-least assists per game, yet it only
# forces ≈ 12.2 turnovers per game (4th-least league-wide: only Venezia, Cantù,
# and Tortona force less with ≈ 11.3, ≈ 9.7, and ≈ 9.6, respectively).
# Similarly, Venezia the 5th-least assists per game (≈ 17.6), yet it only forces
# the 3rd-least turnovers per game.
# On the other side, Varese concedes the 6th-most assists per game (≈ 18.8, tied
# with Maxima Roma), but it forces the most turnovers per game league-wide.
# The same goes for Treviso, conceding the 3rd-most assists per game (≈ 20.2)
# but forcing ≈ 13.9 turnovers per game (5th-most league-wide).
# Last, BC Roma concedes as many assists per game as it records (≈ 21.2).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[1]]), the team is trailing (i.e., recording less) in every
# statistical category, apart from per-game turnovers (thus committing more).
# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[2]]), the team is leading (i.e., conceding less) in every
# statistical category, apart from per-game turnovers (thus forcing more).

# Optional cleanup
```

</details>

<details>
<summary>2. GAME-BY-GAME ASSISTS VS. TURNOVERS + POINTS: FOCUS ON A SELECTED TEAM (lines 190–253)</summary>

[View in the R script](03_ast.R#L190-L253). The excerpts omit executable lines.

```text
# 2. GAME-BY-GAME ASSISTS VS. TURNOVERS + POINTS: FOCUS ON A SELECTED TEAM #####

# (Define a function to) investigate the game-by-game scoring, assist and
# turnover performances of both the team of interest and its opponents for all
# games played by the team of interest during the 2026/2027 LBA regular season

# Retain selected statistics for the team of interest and the teams it faced

# On Round 3 against Tortona, Pallacanestro Reggiana recorded its best
# performance in terms of assists (24) and turnovers (5) and a whopping AST/TO
# ≈ 4.8.
# In terms of assists, its worst performance came on Round 7 against Venezia,
# with 13 assists only.
# Interestingly, the same game marked Pallacanestro Reggiana 2nd-best
# performance in terms of turnovers (8) and AST/TO (≈ 1.63).
# As for turnovers, the worst performance came on Round 1 against Trento (19).
# Strangely, over the last three games, the number of points scored and assists
# recorded kept increasing, but so did that of turnovers, resulting in a
# decreasing AST/TO.

# On Round 8 against Varese, Pallacanestro Reggiana conceded the most points (99,
# tied with Napoli on Round 2) and assists (24) and the 2nd-highest AST/TO
# (≈ 1.41, only behind that conceded on Round 4 against Verona, with ≈ 1.91),
# yet it forced the 3rd-most turnovers (17, tied with Trieste on Rounds 9).
# (that game did feel like Pallacanestro Reggiana's worst game of the season...)
# The best performance came on Round 5 against Cantù, to which it conceded 60
# points (the least season-wide) and 12 assists (2nd-least, only behind Tortona's
# 10 assists on Round 3), forcing 19 turnovers (2nd-most, behind Trento's 21 on
# Round 1) and AST/TO ≈ 0.63 (season-low).
# (that Round 1 game did feel like a whole bunch of mistakes from both sides...)

# Optional cleanup
```

</details>

<details>
<summary>3. PLAYER AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME (lines 257–352)</summary>

[View in the R script](03_ast.R#L257-L352). The excerpts omit executable lines.

```text
# 3. PLAYER AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME ####################

# Investigate the average scoring, assist and turnover performances of players
# who played at least five games over the 2026/2027 LBA regular season so far

# Highlight players of a selected team (to be provided to the 'subset' argument
# of the scatterplot() function)

# Select variables to be featured in the scatter plot

# Zoom into the subset of the Cartesian plane corresponding to players who
# average many assists while averaging relatively few turnovers per game

# Restrict the analysis to the 10 LBA players averaging the most assists and/or
# turnovers per game, as well as to players of the team of interest

# Retain selected statistics

# Three out of the 10 best LBA assistmen are among the 10 best scorers
# league-wide as well.
# These players are DeWayne Russel (3rd, ≈ 18.9 PPG), Nico Mannion (7th, ≈ 17.7
# PPG), and Charlie Moore (10th, ≈ 16.6 PPG), with per-game assists of ≈ 5.7
# (10th), ≈ 7.3 (2nd) and 6 (7th, tied with Alessandro Cappelletti),
# respectively.
# Additionally, Colbey Ross (the best assistmen league-wide, averaging ≈ 7.4
# assists per game) and Marcus Carr (3rd-best LBA assistmen, averaging 6.5 APG)
# sit right outside the top-10, being the 11th and 14th best scorer league-wide,
# respectively (averaging ≈ 16.6 and ≈ 15.9 PPG, respectively).

# On the other side, some of the best LBA assistmen average some of the most
# turnovers league-wide as well.
# These players are Charlie Moore (≈ 4.6 TPG, the most league-wide), Darius
# Brown (4 TPG, 3rd-most league-wide), Colbey Ross (≈ 2.7 TPG, 8th-most
# league-wide and tied with Federico Zampini), and Nico Mannion (≈ 2.6 TPG,
# 9th-most league-wide and tied with Alessandro Cappelletti).

# Speedy Smith leads Pallacanestro Reggiana in assists per game with 6.2 (5th
# league-wide).
# Additionally, he averages the least turnovers per game (0.8) among the 10 best
# LBA assistmen, and the 2nd-least among Pallacanestro Reggiana players who
# played at least five games so far in the season (tied with Tomas Woldetensae
# and trailing only Riccardo Visconti's ≈ 0.6).

# Optional cleanup
```

</details>

<details>
<summary>SAVE PLOTS AS PNGs, AND TABLES AS CSVs (lines 357–380)</summary>

[View in the R script](03_ast.R#L357-L380). The excerpts omit executable lines.

```text
# SAVE PLOTS AS PNGs, AND TABLES AS CSVs #######################################

# Modify the title of selected barline plots

# Save plots as PNGs

# Save tables as CSVs

# Optional cleanup
```

</details>

</details>

<a name="how-to-run"></a>

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> Keep `teams_faced` in chronological order if you change the focus team. The turnover CSV has 11 rows despite `top10` in the filename: the script selects the highest rank through that rank minus ten, inclusive.

<a name="results-and-interpretation"></a>

# Results

## Team Assists and Turnovers

Reggiana averaged 17.78 assists and 13.67 turnovers, an assist-to-turnover ratio of 1.30. The teams it had faced averaged a ratio of 1.38 and those still to face averaged 1.53. The scatter plot shows all 16 teams; its colour scale represents points per game.

LBA team assists versus turnovers, coloured by points scored per game ([`01_avg_ast_lba.png`](plots_ast/01_avg_ast_lba.png)); Team averages for Reggiana and its opponent groups ([`01_avg_ast_lba.csv`](tables_ast/01_avg_ast_lba.csv)).

![LBA team assists versus turnovers, coloured by points scored per game](plots_ast/01_avg_ast_lba.png)

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 83.33 | 17.78 | 13.67 | 1.30 |
| Teams Faced | 87.48 | 18 | 13.35 | 1.38 |
| Teams Yet To Face | 89.76 | 18.91 | 12.54 | 1.53 |

## Opponent Assists and Turnovers

Opponents averaged 16.33 assists and 15.11 turnovers against Reggiana. Their ratio of 1.08 was lower than the 1.30 Reggiana recorded in those same fixtures.

Opponent assists versus turnovers, coloured by points allowed per game ([`02_avg_ast_lba_opp.png`](plots_ast/02_avg_ast_lba_opp.png)); Opponent averages for Reggiana and its opponent groups ([`02_avg_ast_lba_opp.csv`](tables_ast/02_avg_ast_lba_opp.csv)).

![Opponent assists versus turnovers, coloured by points allowed per game](plots_ast/02_avg_ast_lba_opp.png)

| Team | AVG PTS | AVG AST | AVG TOV | AVG AST/TO |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 86 | 16.33 | 15.11 | 1.08 |
| Teams Faced | 88.64 | 18.43 | 12.73 | 1.50 |
| Teams Yet To Face | 87.57 | 18.50 | 13.22 | 1.41 |

## Reggiana Game by Game

Round 3 against Tortona combined Reggiana’s highest assist total (24) with its fewest turnovers (five), giving a ratio of 4.80. By contrast, its 20 assists in the opener against Trento came with 19 turnovers.

Reggiana assists, turnovers, and scoring by game ([`03_gbg_ast_team.csv`](tables_ast/03_gbg_ast_team.csv)).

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

## Opponents Game by Game

Varese recorded the most assists against Reggiana (24), but Verona had the highest assist-to-turnover ratio (21 assists to 11 turnovers, or 1.91). Cantù recorded the lowest ratio, with 12 assists and 19 turnovers.

Opponent assists, turnovers, and scoring against Reggiana by game ([`04_gbg_ast_team_opp.csv`](tables_ast/04_gbg_ast_team_opp.csv)).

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

## Player Assists and Turnovers

Colbey Ross led the eligible players with 7.44 assists per game, just ahead of Niccolò Mannion (7.33). The zoomed plot isolates players with 4–8 assists and no more than 2.5 turnovers per game; it is not a second ranking. Charlie Edward Moore illustrates why both axes matter: he averaged 6.00 assists but also a league-high 4.62 turnovers.

LBA player assists versus turnovers, with Reggiana players highlighted ([`03_avg_ast_lba_players.png`](plots_ast/03_avg_ast_lba_players.png)); League assists-per-game leaders ([`05_avg_ast_lba_players_top10.csv`](tables_ast/05_avg_ast_lba_players_top10.csv)).

![LBA player assists versus turnovers, with Reggiana players highlighted](plots_ast/03_avg_ast_lba_players.png)

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Colbey Ross | Trieste | 9 | 16.56 | 7.44 | 2.67 | 2.79 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 7.33 | 2.56 | 2.87 |
| Marcus Carr | Bologna | 8 | 15.88 | 6.50 | 1.75 | 3.71 |
| Xavier Moon | Maxima Roma | 8 | 11.50 | 6.50 | 2.25 | 2.89 |
| Speedy Smith | Reggio Emilia | 5 | 7 | 6.20 | 0.80 | 7.75 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6 | 4.62 | 1.30 |
| Alessandro Cappelletti | Treviso | 9 | 14.33 | 6 | 2.56 | 2.35 |
| Zan Sisko | Udine | 7 | 8.86 | 5.86 | 2 | 2.93 |
| DeWayne Russell | Treviso | 9 | 18.89 | 5.67 | 2.44 | 2.32 |

Player assists versus turnovers: zoomed view ([`04_avg_ast_lba_players_zoom.png`](plots_ast/04_avg_ast_lba_players_zoom.png)); League turnovers-per-game leaders (11 exported rows) ([`06_avg_tov_lba_players_top10.csv`](tables_ast/06_avg_tov_lba_players_top10.csv)).

![Player assists versus turnovers: zoomed view](plots_ast/04_avg_ast_lba_players_zoom.png)

| Player | Team | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6 | 4.62 | 1.30 |
| Charles Brown | Trento | 9 | 11.33 | 2.67 | 4 | 0.67 |
| Darius Brown | Trento | 9 | 8.33 | 6.11 | 3.33 | 1.83 |
| Hunter Hale | Varese | 9 | 21.22 | 4.22 | 3 | 1.41 |
| Savion Flagg | Cantù | 9 | 14.33 | 2.78 | 2.78 | 1 |
| David Duke | Varese | 9 | 12.89 | 4.44 | 2.78 | 1.60 |
| Andrew Andrews | Verona | 8 | 11 | 4.62 | 2.75 | 1.68 |
| Colbey Ross | Trieste | 9 | 16.56 | 7.44 | 2.67 | 2.79 |
| Federico Zampini | Verona | 9 | 12.11 | 4.67 | 2.67 | 1.75 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 7.33 | 2.56 | 2.87 |
| Alessandro Cappelletti | Treviso | 9 | 14.33 | 6 | 2.56 | 2.35 |

## Pallacanestro Reggiana Players

Speedy Smith averaged 6.20 assists and just 0.80 turnovers, a ratio of 7.75 across five appearances. Lorenzo Uglietti ranked second on the team at 3.67 assists per game across all nine fixtures.

Reggiana player assists, turnovers, and scoring ([`07_avg_ast_tov_team_players.csv`](tables_ast/07_avg_ast_tov_team_players.csv)).

| Player | GP | AVG PTS | AVG AST | AVG TOV | AST/TO |
| --- | ---: | ---: | ---: | ---: | ---: |
| Speedy Smith | 5 | 7 | 6.20 | 0.80 | 7.75 |
| Lorenzo Uglietti | 9 | 5.89 | 3.67 | 2.11 | 1.74 |
| Rob Edwards | 8 | 8 | 2.38 | 2 | 1.19 |
| Jaylen Barford | 9 | 16 | 1.56 | 1.44 | 1.08 |
| Luca Severini | 9 | 8.33 | 1.33 | 1 | 1.33 |
| Riccardo Visconti | 9 | 11 | 1.33 | 0.56 | 2.40 |
| JT Thor | 9 | 6.33 | 0.67 | 2 | 0.33 |
| Jaime Echenique | 8 | 8.75 | 0.62 | 0.88 | 0.71 |
| Derek Ogbeide | 8 | 7.25 | 0.50 | 1.38 | 0.36 |
| Tomas Woldetensae | 5 | 2.80 | 0.40 | 0.80 | 0.50 |
