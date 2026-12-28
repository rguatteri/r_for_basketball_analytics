# Player Profiles

This analysis uses `BasketballAnalyzeR::radialprofile()` to compare the profiles of league-wide statistical leaders and Pallacanestro Reggiana players. The plots use ten per-40-minute measures spanning shooting (2-pointers, 3-pointers, and free throws made), rebounding (offensive and defensive rebounds), playmaking (assists), defence (turnovers, steals, and blocks), and fouls drawn.

> ⚠️ Although radial plots enable a quick comparison of different profiles, they must be interpreted carefully. Most notably, all axes have the same scale, which ranges from the absolute minimum to the absolute maximum of all variables analyzed (the midpoint between them is marked with a dashed blue line). Consequently, one should select variables having about the same scale, otherwise some of them would be shrunk on axes set with a scale that is too wide for them. Furthermore, it is advisable to preliminarily standardize variables (i.e., manipulate so as to have mean = 0 and standard deviation = 1) by setting `std = TRUE` inside the `radialprofile()` call (on the other hand, standardization should be avoided when analyzing less than 5-6 players). By using `std = TRUE`, the dashed blue line marks the average value.


## Contents

| File/Directory | Purpose |
|---|---|
| [`04_player_profile.R`](04_player_profile.R) | R script containing the complete analysis |
| [`plots_player_profile/`](plots_player_profile/) | 5 result PNG figures |

## Dependencies and Input Data

The `04_player_profile.R` script requires `BasketballAnalyzeR`, `dplyr`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv) and [`pbox_lba_full.csv`](../00_data/tables_data/pbox_lba_full.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Prepare Player Inputs:** aggregate personal fouls drawn from the player-game data, match the result to the player summary, and keep players with at least 150 minutes played.
- **Select Comparison Groups:** rank players separately by average points, rebounds, assists, and stocks per game, then retain the 10-highest ranked players for each variable (including ties).
- **Compare profiles:** produce players' profiles based on selected game variables; set `std = TRUE` inside the `radialprofile()` call so that each measure is centred and scaled within the comparison group.
- **Focus on Pallacanestro Reggiana:** produce a separate panel for eligible Pallacanestro Reggiana players.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed` and set it to a team name as stored in the player summaries.

# Results

## Scoring Leaders

The profiles of the league’s leading scorers are displayed in the picture below ([`01_lba_best_scorers_profile.png`](plots_player_profile/01_lba_best_scorers_profile.png)).

![Standardised profiles of the league’s leading scorers](plots_player_profile/01_lba_best_scorers_profile.png)

The scoring leaderboard selects the players, but the spokes describe how they play. Quincy Olivari and Hunter Hale heavily rely on three pointers, while DeWayne Russell scores most of his points on two-pointers. Lajae Jones's profile provides a glimpse to his contribution on both ends of the court; similarly, the profiles of JP Macura, Nico Mannion, and Charlie Moore highlight their contribution in terms of steals, assists, and/or turnovers. Colbey Ross draws the most personal fouls, leading him to attempt (and score) a significant number of free throws.

## Rebounding Leaders

The profiles of the league’s leading rebounders are displayed in the picture below ([`02_lba_best_rebounders_profile.png`](plots_player_profile/02_lba_best_rebounders_profile.png)).

![Standardised profiles of the league’s leading rebounders](plots_player_profile/02_lba_best_rebounders_profile.png)

Mike Tobey and Lajae Jones illustrate why offensive and defensive rebounds are separate spokes: they collect the most offensive and defensive rebounds per game, respectively. Additionally, the profiles of Miro Bilan, Brekkott Chapman, and Ismael Kamagate highlight their contribution in terms of fouls drawn, assists, and/or turnovers.

> ⚠️ Data related to Ze'Rik Onyema only cover his stint in Scafati, which he left to move to Milano after Round 9. The reason is, `pbox_lba` discriminates between player’s performances for different clubs.

## Assists Leaders

The profiles of the league’s leading assistmen are displayed in the picture below ([`03_lba_best_assistmen_profile.png`](plots_player_profile/03_lba_best_assistmen_profile.png)).

![Standardised profiles of the league’s assists leaders](plots_player_profile/03_lba_best_assistmen_profile.png)

The assists and turnovers spokes need not move together: Colbey Ross and Charlie Moore lead the league in assists and turnovers, respectively. The former also leads in fouls drawn per game, while Xavier Moon leads in blocks. Alessandro Cappelletti and Zan Sisko collect the most defensive and offensive rebounds per game, respectively.

## Stocks Leaders

The profiles of the league leaders by stocks are displayed in the picture below ([`04_lba_best_stocks_profile.png`](plots_player_profile/04_lba_best_stocks_profile.png)).

![Standardised profiles of the league’s stocks leaders](plots_player_profile/04_lba_best_stocks_profile.png)

Similar rankings can reflect different defensive contributions: Lajae Jones averages 2 steals and ≈ 1.3 blocks per game, while JP Macura averages 1.9 steals and 0.3 blocks per game.

## Pallacanestro Reggiana Players

The profiles of Pallacanestro Reggiana’s eligible players are displayed in the picture below ([`05_team_players_profile.png`](plots_player_profile/05_team_players_profile.png)).

![Standardised profiles of Reggiana players](plots_player_profile/05_team_players_profile.png)

Jaylen Barford, Derek Ogbeide, Speedy Smith, and JT Thor lead in points, rebounds, assists, and stocks, respectively.
