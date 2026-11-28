# Player Profiles

This analysis uses `BasketballAnalyzeR::radialprofile()` to compare the statistical profiles of league leaders and Reggiana players. The plots use ten per-game measures spanning shooting, rebounding, playmaking, defence, and fouls drawn.

[Back to repository overview](../README.md)

## Contents

| File or directory | Purpose |
|---|---|
| [`04_player_profile.R`](04_player_profile.R) | R script containing the complete analysis. |
| [`plots_player_profile/`](plots_player_profile/) | 5 saved PNG figures. |

## Input data and dependencies

Inputs: [`pbox_lba.csv`](../00_data/pbox_lba.csv), [`pbox_lba_full.csv`](../00_data/pbox_lba_full.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

R packages: [`BasketballAnalyzeR`](https://cran.r-project.org/web/packages/BasketballAnalyzeR/index.html), `dplyr`, `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all project dependencies.

## Analysis workflow

- **Prepare player inputs:** Aggregate personal fouls drawn from the player-game data, match the result to the player summary, and keep players with at least five appearances.
- **Select comparison groups:** Rank players separately by points, rebounds, assists, and stocks per game. Retain ranks 1–10 including ties, and produce a separate panel for eligible Reggiana players.
- **Compare profiles:** Plot made two-pointers, made three-pointers, made free throws, offensive rebounds, defensive rebounds, assists, turnovers, steals, blocks, and fouls drawn. Use `std = TRUE` so each measure is centred and scaled within the comparison group.

## Results and interpretation

Compare the shapes within a panel rather than treating them as overall player scores. A larger value on the turnover axis means more turnovers, and a position on one panel is relative to that panel’s group, not to all LBA players.

## How to run

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The saved results below can be read without running R.

Set `team_analyzed` to a team name as stored in the player summaries to change the team-only panel.

## Plots

### League leaders

#### Standardised profiles of the league’s leading scorers

![Standardised profiles of the league’s leading scorers](plots_player_profile/01_lba_best_scorers_profile.png)

[`01_lba_best_scorers_profile.png`](plots_player_profile/01_lba_best_scorers_profile.png)

#### Standardised profiles of the league’s leading rebounders

![Standardised profiles of the league’s leading rebounders](plots_player_profile/02_lba_best_rebounders_profile.png)

[`02_lba_best_rebounders_profile.png`](plots_player_profile/02_lba_best_rebounders_profile.png)

#### Standardised profiles of the league’s assists leaders

![Standardised profiles of the league’s assists leaders](plots_player_profile/03_lba_best_assistmen_profile.png)

[`03_lba_best_assistmen_profile.png`](plots_player_profile/03_lba_best_assistmen_profile.png)

#### Standardised profiles of the league’s stocks leaders

![Standardised profiles of the league’s stocks leaders](plots_player_profile/04_lba_best_stocks_profile.png)

[`04_lba_best_stocks_profile.png`](plots_player_profile/04_lba_best_stocks_profile.png)

### Pallacanestro Reggiana

#### Standardised profiles of Reggiana players

![Standardised profiles of Reggiana players](plots_player_profile/05_team_players_profile.png)

[`05_team_players_profile.png`](plots_player_profile/05_team_players_profile.png)

This folder does not include a separate results-table directory.

## Original R script comments

The sections below reproduce every comment in [`04_player_profile.R`](04_player_profile.R) in source order, including inline annotations and commented-out code. Some comments record draft alternatives or use older labels; the workflow and usage notes above describe the supplied files.

<details>
<summary>Introduction (lines 1–6)</summary>

[View in the R script](04_player_profile.R#L1-L6). The excerpts omit executable lines.

```text
# This script leverages the BasketballAnalyzeR::radialprofile() function to
# produce radial plots, which can be used to visualize teams' and players'
# profiles.
# In radial plots, numeric values are plotted as distances from the center of a
# circular field, in the directions defined by angles obtained by dividing the
# 360-degree angle as many times as the number of considered variables (!).
```

</details>

<details>
<summary>Note on Results (lines 9–28)</summary>

[View in the R script](04_player_profile.R#L9-L28). The excerpts omit executable lines.

```text
# Note on Results ##############################################################

# Radial plots can be useful when an immediate comparison of different profiles
# is necessary.
# However, one must be wary in interpreting them.
# All axes have the same scale, ranging from the absolute minimum to the
# absolute maximum of all the analyzed variables (with the dashed blue line in
# the midpoint between them).
# In light of this, one should select game features having about the same scale,
# otherwise some variables would be shrinked on axes set with a scale that is
# too wide for them.
# This would prevent assessing differences among players with respect to those
# variables.

# In this situation, it is recommended to complement the analysis with the graph
# obtained by setting the 'std' argument to TRUE.
# This way, the analyzed variables are preliminarily standardized (i.e.,
# manipulated so as to have mean = 0 and SD = 1).
# Please note that standardization should be avoided when analyzing less than
# 5-6 players.
```

</details>

<details>
<summary>Setup (lines 31–68)</summary>

[View in the R script](04_player_profile.R#L31-L68). The excerpts omit executable lines.

```text
# Setup ########################################################################

# Load the required packages

# Load the required data sets (replace these paths with real ones)

# Compute total personal fouls drawn by each players

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba (if so, all calls below return TRUE)
# TRUE
# TRUE
# TRUE
# TRUE

# Define a character vector storing the name of the team of interest

# Initialize empty lists to store plots produced by each radialprofile() call

# Initialize an empty list to store plots to be saved

# Output: radial plots (replace these paths with real ones)
```

</details>

<details>
<summary>1. PROFILE OF THE 10 BEST LBA SCORERS (PPG) (lines 77–107)</summary>

[View in the R script](04_player_profile.R#L77-L107). The excerpts omit executable lines.

```text
# 1. PROFILE OF THE 10 BEST LBA SCORERS (PPG) ##################################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average points per game (PPG) scored by each such player, and retain
# the 10 best LBA scorers (i.e., averaging the most PPG)

# Define a function to select variables to be featured in radial plots

# Create standardized radial plots for the 10 best LBA scorers

# Optional cleanup
```

</details>

<details>
<summary>2. PROFILE OF THE 10 BEST LBA REBOUNDERS (RPG) (lines 111–134)</summary>

[View in the R script](04_player_profile.R#L111-L134). The excerpts omit executable lines.

```text
# 2. PROFILE OF THE 10 BEST LBA REBOUNDERS (RPG) ###############################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average rebounds per game (RPG) recorded by each such player, and
# retain the 10 best LBA rebounders (i.e., averaging the most RPG)

# Select variables to be featured in radial plots

# Create standardized radial plots for the 10 best LBA rebounders

# Optional cleanup
```

</details>

<details>
<summary>3. PROFILE OF THE 10 BEST LBA ASSISTMEN (APG) (lines 138–190)</summary>

[View in the R script](04_player_profile.R#L138-L190). The excerpts omit executable lines.

```text
# 3. PROFILE OF THE 10 BEST LBA ASSISTMEN (APG) ################################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average assists per game (APG) recorded by each such player, and
# retain the 10 best LBA assistmen (i.e., averaging the most APG)

# Select variables to be featured in radial plots

# Create standardized radial plots for the 10 best LBA rebounders

# Optional cleanup

# 4. PROFILE OF THE 10 BEST LBA PLAYERS BY STOCKS (STEALS + BLOCKS) PER-GAME ####

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average STOCKS per game (SPG) recorded by each such player, and
# retain the 10 best LBA players by STOCKS (i.e., averaging the most SPG)

# Select variables to be featured in radial plots

# Create standardized radial plots for the 10 best LBA rebounders

# Optional cleanup
```

</details>

<details>
<summary>5. PLAYERS' PROFILE OF A SELECTED TEAM (lines 194–229)</summary>

[View in the R script](04_player_profile.R#L194-L229). The excerpts omit executable lines.

```text
# 5. PLAYERS' PROFILE OF A SELECTED TEAM #######################################

# Attach personal fouls drawn by each player to pbox_lba, then filter for
# players of a selected team who played at least five games over the 2026/2027
# LBA regular season so far

# Select variables to be featured in radial plots

# Create standardized radial plots for players of the selected team

# Optional cleanup

# Save radial plots as PNGs

# N.B. Manually saving each radial plot arrangement to PNG might actually be the
# best export method.
# Indeed the workflow designed here creates a black band separating radial plots
# into rows and/or columns.

# Optional cleanup
```

</details>
