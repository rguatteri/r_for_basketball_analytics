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

## Results and Interpretation

Pallacanestro Reggiana ranks third in offensive pace (1.943 possessions per minute) and seventh in defensive rating (111.40), but 13th in both offensive rating (107.24) and net rating (−4.16). In this sample, the team played quickly on offence without scoring efficiently per possession.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ The team and opponent summaries use the same team order. If you switch the focus team, update `team_analyzed`, `team_analyzed_title`, the `teams_faced` vector, and the selected-team colour mapping. Please note that in the `teams_faced` vector, teams must be listed based on the order they were faced by the analyzed team according to the official LBA schedule.

## Plots

### Combined figures

#### Pace, offensive and defensive ratings, and net rating: Reggiana focus

![Pace, offensive and defensive ratings, and net rating: Reggiana focus](plots_pace_rtgs_ff/01_pace_rtgs.png)

[`01_pace_rtgs.png`](plots_pace_rtgs_ff/01_pace_rtgs.png)

#### Offensive Four Factors: league-wide and Reggiana focus

![Offensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/02_off.png)

[`02_off.png`](plots_pace_rtgs_ff/02_off.png)

#### Defensive Four Factors: league-wide and Reggiana focus

![Defensive Four Factors: league-wide and Reggiana focus](plots_pace_rtgs_ff/03_dff.png)

[`03_dff.png`](plots_pace_rtgs_ff/03_dff.png)

### Individual figures

#### Offensive versus defensive pace

![Offensive versus defensive pace](plots_pace_rtgs_ff/04_pace.png)

[`04_pace.png`](plots_pace_rtgs_ff/04_pace.png)

#### Offensive versus defensive rating

![Offensive versus defensive rating](plots_pace_rtgs_ff/05_rtgs.png)

[`05_rtgs.png`](plots_pace_rtgs_ff/05_rtgs.png)

#### Net rating by team

![Net rating by team](plots_pace_rtgs_ff/06_nrtg.png)

[`06_nrtg.png`](plots_pace_rtgs_ff/06_nrtg.png)

#### League-wide Offensive Four Factors

![League-wide Offensive Four Factors](plots_pace_rtgs_ff/07_off_lba.png)

[`07_off_lba.png`](plots_pace_rtgs_ff/07_off_lba.png)

#### Offensive Four Factors with opponent groups highlighted

![Offensive Four Factors with opponent groups highlighted](plots_pace_rtgs_ff/08_off_focus.png)

[`08_off_focus.png`](plots_pace_rtgs_ff/08_off_focus.png)

#### League-wide Defensive Four Factors

![League-wide Defensive Four Factors](plots_pace_rtgs_ff/09_dff_lba.png)

[`09_dff_lba.png`](plots_pace_rtgs_ff/09_dff_lba.png)

#### Defensive Four Factors with opponent groups highlighted

![Defensive Four Factors with opponent groups highlighted](plots_pace_rtgs_ff/10_dff_focus.png)

[`10_dff_focus.png`](plots_pace_rtgs_ff/10_dff_focus.png)

## Result tables

### League-wide rankings

#### Offensive and defensive pace

[`01_lba_pace.csv`](tables_pace_rtgs_ff/01_lba_pace.csv)

| Team | PACE Off | PACE Off Ranking | PACE Def | PACE Def Ranking |
| --- | ---: | ---: | ---: | ---: |
| BC Roma | 2 | 1 | 1.996 | 16 |
| Bologna | 1.927 | 7 | 1.952 | 13 |
| Cantù | 1.874 | 13 | 1.883 | 4 |
| Maxima Roma | 1.912 | 10 | 1.937 | 11 |
| Milano | 1.865 | 14 | 1.863 | 3 |
| Napoli | 1.907 | 12 | 1.884 | 5 |
| Reggio Emilia | 1.943 | 3 | 1.93 | 10 |
| Scafati | 1.915 | 9 | 1.912 | 7 |
| Tortona | 1.825 | 16 | 1.826 | 1 |
| Trento | 1.93 | 6 | 1.952 | 14 |
| Treviso | 1.938 | 5 | 1.957 | 15 |
| Trieste | 1.942 | 4 | 1.951 | 12 |
| Udine | 1.852 | 15 | 1.833 | 2 |
| Varese | 1.959 | 2 | 1.927 | 9 |
| Venezia | 1.91 | 11 | 1.899 | 6 |
| Verona | 1.917 | 8 | 1.914 | 8 |

#### Offensive, defensive, and net ratings

[`02_lba_rtgs.csv`](tables_pace_rtgs_ff/02_lba_rtgs.csv)

| Team | ORtg | ORtg Ranking | DRtg | DRtg Ranking | NRtg | NRtg Ranking |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 123.13 | 2 | 123.69 | 16 | -0.560000000000002 | 8 |
| Bologna | 125.09 | 1 | 110.45 | 5 | 14.64 | 1 |
| Cantù | 100.51 | 16 | 118.41 | 14 | -17.9 | 16 |
| Maxima Roma | 117.11 | 6 | 109.71 | 4 | 7.40000000000001 | 3 |
| Milano | 117.4 | 5 | 107.63 | 1 | 9.77000000000001 | 2 |
| Napoli | 121.22 | 3 | 117.24 | 12 | 3.98 | 5 |
| Reggio Emilia | 107.24 | 13 | 111.4 | 7 | -4.16000000000001 | 13 |
| Scafati | 106.63 | 14 | 116.53 | 11 | -9.90000000000001 | 15 |
| Tortona | 116.32 | 8 | 121.38 | 15 | -5.06 | 14 |
| Trento | 106.22 | 15 | 108 | 2 | -1.78 | 10 |
| Treviso | 115.53 | 9 | 113.27 | 8 | 2.26000000000001 | 7 |
| Trieste | 120.01 | 4 | 114.34 | 9 | 5.67 | 4 |
| Udine | 107.72 | 12 | 110.93 | 6 | -3.21000000000001 | 11 |
| Varese | 113.17 | 10 | 109.2 | 3 | 3.97 | 6 |
| Venezia | 111.01 | 11 | 114.99 | 10 | -3.97999999999999 | 12 |
| Verona | 116.63 | 7 | 118.29 | 13 | -1.66000000000001 | 9 |

#### Offensive Four Factors and differences from the league mean

[`03_lba_off.csv`](tables_pace_rtgs_ff/03_lba_off.csv)

| Team | eFG% Off | eFG% Off Ranking | eFG% Off Diff | TO Ratio Off | TO Ratio Off Ranking | TO Ratio Off Diff | REB% Off | REB% Off Ranking | REB% Off Diff | FT Rate Off | FT Rate Off Ranking | FT Rate Off Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 59.1 | 1 | 5.63 | 15.48 | 6 | -1.44 | 31.97 | 10 | -0.96 | 21.62 | 16 | -4.77 |
| Bologna | 56.87 | 3 | 3.4 | 14.22 | 2 | -2.7 | 35.65 | 3 | 2.72 | 26.84 | 8 | 0.45 |
| Cantù | 49.2 | 16 | -4.27 | 18.46 | 13 | 1.54 | 26.63 | 16 | -6.3 | 25.4 | 11 | -0.99 |
| Maxima Roma | 53.72 | 8 | 0.25 | 14.82 | 4 | -2.1 | 31.02 | 12 | -1.91 | 28.72 | 5 | 2.33 |
| Milano | 54.15 | 6 | 0.68 | 16.46 | 7 | -0.46 | 33.33 | 8 | 0.4 | 29.71 | 3 | 3.32 |
| Napoli | 58.45 | 2 | 4.98 | 17.05 | 9 | 0.13 | 33.77 | 6 | 0.84 | 25.09 | 12 | -1.3 |
| Reggio Emilia | 50.91 | 14 | -2.56 | 17.59 | 10 | 0.67 | 30.66 | 13 | -2.27 | 22.76 | 14 | -3.63 |
| Scafati | 53.18 | 10 | -0.29 | 19 | 14 | 2.08 | 30.6 | 14 | -2.33 | 23.5 | 13 | -2.89 |
| Tortona | 53.33 | 9 | -0.14 | 13.96 | 1 | -2.96 | 29.38 | 15 | -3.55 | 29.3 | 4 | 2.91 |
| Trento | 51.41 | 13 | -2.06 | 21.73 | 16 | 4.81 | 33.63 | 7 | 0.7 | 27.34 | 6 | 0.95 |
| Treviso | 51.54 | 11 | -1.93 | 14.99 | 5 | -1.93 | 35.9 | 2 | 2.97 | 29.76 | 2 | 3.37 |
| Trieste | 54.16 | 5 | 0.69 | 14.73 | 3 | -2.19 | 32.66 | 9 | -0.27 | 31.28 | 1 | 4.89 |
| Udine | 49.25 | 15 | -4.22 | 17.61 | 11 | 0.69 | 34.37 | 5 | 1.44 | 22.02 | 15 | -4.37 |
| Varese | 54.81 | 4 | 1.34 | 19.58 | 15 | 2.66 | 34.93 | 4 | 2 | 27.03 | 7 | 0.64 |
| Venezia | 51.5 | 12 | -1.97 | 16.92 | 8 | 0 | 31.67 | 11 | -1.26 | 25.79 | 10 | -0.6 |
| Verona | 53.91 | 7 | 0.44 | 18.11 | 12 | 1.19 | 40.67 | 1 | 7.74 | 26.12 | 9 | -0.27 |

#### Defensive Four Factors and differences from the league mean

[`04_lba_dff.csv`](tables_pace_rtgs_ff/04_lba_dff.csv)

| Team | eFG% Def | eFG% Def Ranking | eFG% Def Diff | TO Ratio Def | TO Ratio Def Ranking | TO Ratio Def Diff | REB% Def | REB% Def Ranking | REB% Def Diff | FT Rate Def | FT Rate Def Ranking | FT Rate Def Diff |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| BC Roma | 57.5 | 15 | 3.99 | 15.38 | 13 | -1.54 | 66.86 | 9 | -0.27 | 30.32 | 14 | 3.7 |
| Bologna | 51.54 | 4 | -1.97 | 17.26 | 8 | 0.34 | 67.8 | 6 | 0.67 | 24.68 | 6 | -1.94 |
| Cantù | 55.41 | 12 | 1.9 | 12.49 | 16 | -4.43 | 69.97 | 3 | 2.84 | 18.5 | 2 | -8.12 |
| Maxima Roma | 50.33 | 3 | -3.18 | 16.92 | 9 | 0 | 67.37 | 8 | 0.24 | 27.26 | 9 | 0.64 |
| Milano | 49.39 | 2 | -4.12 | 19.26 | 4 | 2.34 | 64.55 | 14 | -2.58 | 28.75 | 12 | 2.13 |
| Napoli | 54.62 | 11 | 1.11 | 19.91 | 2 | 2.99 | 65.88 | 11 | -1.25 | 43.65 | 16 | 17.03 |
| Reggio Emilia | 52.42 | 7 | -1.09 | 19.57 | 3 | 2.65 | 66.14 | 10 | -0.99 | 33.63 | 15 | 7.01 |
| Scafati | 59.22 | 16 | 5.71 | 17.44 | 6 | 0.52 | 71.92 | 1 | 4.79 | 18.43 | 1 | -8.19 |
| Tortona | 55.73 | 13 | 2.22 | 12.9 | 15 | -4.02 | 67.58 | 7 | 0.45 | 22.92 | 5 | -3.7 |
| Trento | 49.35 | 1 | -4.16 | 17.36 | 7 | 0.44 | 65.07 | 13 | -2.06 | 24.72 | 7 | -1.9 |
| Treviso | 52.33 | 6 | -1.18 | 17.5 | 5 | 0.58 | 61.6 | 16 | -5.53 | 20.96 | 3 | -5.66 |
| Trieste | 53.18 | 10 | -0.33 | 16.23 | 12 | -0.69 | 65.63 | 12 | -1.5 | 21.5 | 4 | -5.12 |
| Udine | 52.79 | 8 | -0.72 | 16.44 | 10 | -0.48 | 71.12 | 2 | 3.99 | 27.88 | 11 | 1.26 |
| Varese | 52.09 | 5 | -1.42 | 20.9 | 1 | 3.98 | 64 | 15 | -3.13 | 29.84 | 13 | 3.22 |
| Venezia | 53.01 | 9 | -0.5 | 14.72 | 14 | -2.2 | 69.03 | 5 | 1.9 | 27.26 | 9 | 0.64 |
| Verona | 57.31 | 14 | 3.8 | 16.4 | 11 | -0.52 | 69.59 | 4 | 2.46 | 25.65 | 8 | -0.97 |

### Reggiana and opponent-group averages

#### Pace comparison

[`05_team_pace.csv`](tables_pace_rtgs_ff/05_team_pace.csv)

| Team | PACE Off | PACE Def |
| --- | ---: | ---: |
| Pallacanestro Reggiana | 1.94266666666667 | 1.93 |
| Teams Faced | 1.91129013031296 | 1.91021203395176 |
| Teams Yet To Face | 1.9117135971588 | 1.91545383054287 |

#### Ratings comparison

[`06_team_rtgs.csv`](tables_pace_rtgs_ff/06_team_rtgs.csv)

| Team | ORtg | DRtg | NRtg |
| --- | ---: | ---: | ---: |
| Pallacanestro Reggiana | 107.24 | 111.4 | -4.16000000000001 |
| Teams Faced | 113.4 | 115.01 | -1.61 |
| Teams Yet To Face | 116.18 | 113.16 | 3.02 |

#### Offensive Four Factors comparison

[`07_team_off.csv`](tables_pace_rtgs_ff/07_team_off.csv)

| Team | eFG% Off | TO Ratio Off | REB% Off | FT Rate Off |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 50.91 | 17.59 | 30.66 | 22.76 |
| Teams Faced | 53.15 | 17.28 | 33.25 | 27.46 |
| Teams Yet To Face | 54.38 | 16.26 | 32.82 | 25.4 |

#### Defensive Four Factors comparison

[`08_team_dff.csv`](tables_pace_rtgs_ff/08_team_dff.csv)

| Team | eFG% Def | TO Ratio Def | REB% Def | FT Rate Def |
| --- | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 52.42 | 19.57 | 66.14 | 33.63 |
| Teams Faced | 53.67 | 16.49 | 66.48 | 26.11 |
| Teams Yet To Face | 53.46 | 17.12 | 68.27 | 26.22 |

## Original R script comments

The sections below reproduce every comment in [`01_pace_rtgs_ff.R`](01_pace_rtgs_ff.R) in source order, including inline annotations and commented-out code. Some comments record draft alternatives or use older labels; the workflow and usage notes above describe the supplied files.

<details>
<summary>Introduction (lines 1–9)</summary>

[View in the R script](01_pace_rtgs_ff.R#L1-L9). The excerpts omit executable lines.

```text
# This script leverages the BasketballAnalyzeR::fourfactors() function to
# compute and graphically represent possessions, pace, Offensive and Defensive
# Ratings (ORtg, DRtg), and Four Factors for all teams competing in the
# 2026/2027 Lega Basket Serie A (LBA) regular season.
# Four Factors include: Effective Field Goal Percentage (eFG%), Turnovers per
# possession (TO Ratio), Rebounding percentages (REB%), and Free Throw Rate
# (FT Rate).
# These statistics are computed according to Kubatko et al., 2007
# https://vishub.org/officedocs/18024.pdf#page=1.00&gsr=0
```

</details>

<details>
<summary>Setup (lines 12–123)</summary>

[View in the R script](01_pace_rtgs_ff.R#L12-L123). The excerpts omit executable lines.

```text
# Setup ########################################################################

# Load the required packages

# Load the required data sets (replace these paths with real ones)

# Define a character vector storing the name of the team of interest

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in plots' titles

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the 2026/2027 LBA regular season

# N.B. Teams must be listed based on the (chronological) order they were faced
# by the analyzed team.

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest

# Compute statistics for all teams

# The 'lba_FF' object (of class 'fourfactors') contains a data frame where
# each column lists the values of the aforementioned statistics for each team

# N.B. Renaming columns for the lba_FF object might cause errors when plotting
# statistics.
# I tried renaming lba_FF columns for clarity as follows:
#Store appropriate column names for FF data frames in a character vector
#FF_colnames <- c("Team", "POSS.Off", "POSS.Def", "PACE.Off", "PACE.Def","ORtg",
#                 "DRtg", "eFGp.Off", "TORatio.Off", "REBp.Off", "FTRate.Off",
#                 "eFGp.Def", "TORatio.Def", "REBp.Def", "FTRate.Def")
#Rename columns appropriately
#colnames(lba_FF) <- c(FF_colnames)
# However, when trying to plot statistics, I got the following error message:
#Error in data.frame(Team = rep(Team, 4), Factor = rep(x_lbls, each = nr),  : 
#arguments imply differing number of rows: 24, 0
#In addition: 
#  Warning messages:
#  1: In mean.default(F1.Off) :
#  argument is not numeric or logical: returning NA
#2: In mean.default(F2.Off) :
#  argument is not numeric or logical: returning NA
#3: In mean.default(F3.Off) :
#  argument is not numeric or logical: returning NA
#4: In mean.default(F4.Off) :
#  argument is not numeric or logical: returning NA

# Create a list to store league-wide PACE, Rating, and Four Factor tables

# Create a list to store team-level PACE, Ratings, and Four Factors tables

# Store all graphs in a list to separately plot each graph

# 'plot(lba_FF)' plots statistics for the selected teams (i.e., the differences
# between the team and the average of the teams taken into account).
# Four graphs are produced, related to PACE, ORtg and DRtg, Offensive and
# Defensive Four Factors.
# In the bar plots (Offensive/Defensive Four Factors), the bars represent, for
# each team and each Factor, the difference between the team value and the
# average of all teams analyzed.

# Create a distinct list to store (Rating) plots focusing on the selected team

# Create a distinct list to store (Offensive and Defensive Four Factors) plots
# focusing on the selected team and showing a custom legend

# Create a list to store visualizations to be saved

# Define a named character color vector to color each bar of the Four Factors'
# plots based on the identity of the respective team (and the respective jersey
# color).
# In this named character color vector, each name identifies a team, and the
# associated value specifies that team’s color.
# Source: https://www.rpubs.com/mbh/rgbhex

# Define a named character color vector based on the following criteria.
# The name of the team of interest should receive a color of choice (e.g., red).
# The names of the teams already faced by the team of interest so far during the
# 2026/2027 LBA regular season should receive a black color.
# The names of the teams yet to be faced by the team of interest should receive
# a grey color.

# Output: PACE, ORtg/DRtg, Four Factors plots, and related tables, both
# league-wide and focused on the selected team (replace these paths with real
# ones).
```

</details>

<details>
<summary>1. LEAGUE-WIDE ANALYSIS (lines 151–151)</summary>

[View in the R script](01_pace_rtgs_ff.R#L151-L151). The excerpts omit executable lines.

```text
# 1. LEAGUE-WIDE ANALYSIS ######################################################
```

</details>

<details>
<summary>1.1 PACE (lines 154–186)</summary>

[View in the R script](01_pace_rtgs_ff.R#L154-L186). The excerpts omit executable lines.

```text
# 1.1 PACE #####################################################################

# Rank each team based on PACE.Off and PACE.Def.
# PACE.Off values are ranked in decreasing order (the team having the highest
# PACE.Off value is ranked first, the team having the lowest is ranked last).
# PACE.Def values are ranked in increasing order (the team having the lowest
# PACE.Def value is ranked first, the team having the highest is ranked last).

# The fastest-paced team is BC Roma, with PACE Off = 2.
# The same team also holds the highest PACE Def value (≈ 2).
# Most notably, BC Roma plays at a much faster PACE than any other LBA team:
# the second fastest-paced team is Varese, with PACE Off ≈ 1.96 (i.e., playing
# ≈ 0.04 per-minute possessions less than BC Roma) and PACE Def ≈ 1.93.

# The slowest-paced team is Tortona, with PACE Off ≈ 1.83 (i.e., playing ≈ 0.18
# per-minute possessions less than BC Roma).
# The same team also holds the lowest PACE Def value (≈ 1.83).
# Most notably, Tortona plays at a much slower PACE than any other LBA team:
# the second slowest-paced team is Udine, with PACE Off ≈ 1.85 (i.e., playing
# ≈ 0.02 per-minute possessions more than Tortona) and PACE Def ≈ 1.83.

# Milano and Cantù (the third and fourth slowest-paced teams, respectively) also
# play at a considerably slower PACE than other LBA teams (PACE Off ≈ 1.87).

# Reggio Emilia ranks 3rd on PACE Off (≈ 1.94) and 10th on PACE Def (1.93).
```

</details>

<details>
<summary>1.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS (lines 189–257)</summary>

[View in the R script](01_pace_rtgs_ff.R#L189-L257). The excerpts omit executable lines.

```text
# 1.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# Compute the Net Rating (NRtg) for each team, and rank each team based on ORtg,
# DRtg, and NRtg.
# ORtg and NRtg values are ranked in decreasing order (the team having the
# highest value is ranked first, the team having the lowest is ranked last).
# DRtg values are ranked in increasing order (the team having the lowest
# DRtg value is ranked first, the team having the highest is ranked last).

# Best performing teams have high Offensive Rating and relatively low
# Defensive Rating values (i.e., high Net Rating values).

# Bologna has (by far) the best Net Rating among all LBA teams, outscoring its
# opponents by ≈ 15 points over 100 possessions.
# Most notably, Bologna has the highest Offensive Rating among all LBA teams
# (averaging ≈ 125 points over 100 possessions) despite being only the 7th
# fastest-paced team (PACE Off ≈ 1.93), suggesting a good offensive efficiency.
# Additionally, Bologna has the 5th best Defensive Rating among all LBA teams,
# conceding ≈ 110 points over 100 possessions to its opponents.

# Similarly, Milano (the second best performing team in terms of Net Rating,
# outscoring its opponents by ≈ 10 points over 100 possessions) has the 5th
# highest Offensive Rating (averaging ≈ 117 points over 100 possessions) despite
# being the third slowest-paced team.
# Additionally, Milano has the best Defensive Rating among all LBA teams,
# conceding ≈ 108 points over 100 possessions to its opponents.

# The same goes for Napoli (the 5th best performing team in terms of Net Rating,
# outscoring its opponents by ≈ 4 points over 100 possessions), having the third
# highest Offensive Rating (averaging ≈ 121 points over 100 possessions) despite
# being the 5th slowest-paced team (PACE Off ≈ 1.91).
# Most notably, Napoli has the 4th worst Defensive Rating among all LBA teams,
# conceding ≈ 117 points over 100 possessions to its opponents.

# Besides Bologna and Milano, there seems to be a "cluster" of five other teams
# whose Net Rating values are much higher than all other LBA teams.
# These five teams (listed by decreasing values of Net Rating) are Maxima Roma
# (NRtg = 7.4), Trieste (NRtg ≈ 5.7), Napoli (NRtg ≈ 4), Varese (NRtg ≈ 4) and
# Treviso (NRtg ≈ 2.3).

# BC Roma (ranking 8th for Net Rating) is the second best performing team in
# terms of Offensive Rating, averaging ≈ 123 points over 100 possessions.
# However, it is also the worst team in terms of Defensive Rating, conceding
# ≈ 124 points over 100 possessions.

# At the opposite side of the (NRtg) spectrum, Scafati and Cantù are (by far)
# the worst performing teams in terms of Net Rating values among all LBA teams,
# being outscored by their opponents by an average of –9.9 and –17.9 points over
# 100 possessions, respectively).
# These two teams also have the third worst and the worst Offensive Ratings,
# averaging ≈ 107 and ≈ 101 points over 100 possessions, respectively.

# Interestingly, Trento has the second worst Offensive Rating (averaging ≈ 107
# points over 100 possessions), yet it has the second best Defensive Rating
# (conceding 108 points over 100 possessions) and ranks 10th in terms of Net
# Rating (NRtg ≈ –1.8).

# Pallacanestro Reggiana (Reggio Emilia) is the 4th worst performing team in
# terms of both Offensive Rating (ORtg ≈ 107) and Net Rating (NRtg ≈ –4.2),
# while ranking 7th in terms of Defensive Rating (DRtg ≈ 111).
# Being the third fastest-paced team, these data suggest some issues in terms of
# offensive efficiency.
```

</details>

<details>
<summary>1.3 OFFENSIVE FOUR FACTORS (lines 260–327)</summary>

[View in the R script](01_pace_rtgs_ff.R#L260-L327). The excerpts omit executable lines.

```text
# 1.3 OFFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Offensive Four Factors.
# Additionally, for each team and Offensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
# Values for Factors 1 (i.e., Effective Field Goal Percentage [eFG%]), 3
# (i.e., Rebounding Percentage [REB%]), and 4 (i.e., Free Throw Rate
# [FT Rate]) are ranked in decreasing order (the team having the highest
# value for the selected statistic is ranked first, the team having the lowest
# is ranked last).
# Values for Factor 2 (i.e., Turnovers per Possession [TO Ratio]) are ranked in
# increasing order (the team having the lowest value is ranked first, the team
# having the highest is ranked last).

# The three best teams in terms of Offensive Effective Field Goal Percentage
# (eFG% Off) are BC Roma, Napoli, and Bologna (having eFG% Off values of 59.1%,
# ≈ 58.5%, and ≈ 56.9%, respectively).
# This occurrence is consistent with Offensive Rating values, based on which
# these three teams are the best performing teams.
# Plus, being Napoli among the slowest-paced teams, its high ORtg and eFG% Off
# values seem to confirm its good offensive efficiency.
# Overall, teams having high Offensive Rating values tend to rank high in eFG%
# Off values as well.
# The most prominent exceptions are Varese (10th in ORtg, 4th in eFG% Off) and
# Scafati (14th in ORtg, 10th in eFG% Off).

# In terms of Offensive Turnover Ratio (TO Ratio Off), Tortona is the best
# performing team, with TO Ratio Off ≈ 14 (≈ 3 points lower than the league-wide
# average TO Ratio Off).
# On the other hand, Trento is the only team with TO Ratio Off > 20, with TO
# Ratio Off ≈ 21.8 (≈ 4.8 points higher than the league-wide average TO Ratio
# Off).

# In terms of Offensive Rebounding Percentage (REB% Off), Verona is (by far) the
# best performing team, with REB% Off ≈ 40.7% (≈ 7.7% higher than the
# league-wide average REB% Off, and ≈ 4.8% higher than the second best
# performing team, that is Treviso, with REB% Off = 35.9%).
# On the other hand, Tortona and Cantù are the only teams with REB% Off > 30%,
# with REB% Off ≈ 29.4% and ≈ 26.7%, respectively (≈ –3.6% and –6.3% lower than
# the league-wide average REB% Off, respectively).

# In terms of Offensive Free Throw Rate (FT Rate Off), Trieste is the best
# performing team, with FT Rate Off ≈ 31.3 (≈ 4.9 points higher than the
# league-wide average FT Rate Off, and the only team with FT Rate Off > 30).
# On the other hand, BC Roma has the lowest FT Rate Off (≈ 21.6, ≈ 4.8 points
# lower than the league-wide average).

# Pallacanestro Reggiana (Reggio Emilia) ranks:
# 14th in eFG% Off (≈ 50.9%, ≈ 2.6% lower than the league-wide average);
# 10th in TO Ratio Off (≈ 17.6, ≈ 0.7 higher than the league-wide average);
# 13th in REB% Off (≈ 30.7%, ≈ 2.3% lower than the league-wide average);
# 14th in FT Rate Off (≈ 22.8, ≈ 3.6% lower than the league-wide average).
```

</details>

<details>
<summary>1.4 DEFENSIVE FOUR FACTORS (lines 330–401)</summary>

[View in the R script](01_pace_rtgs_ff.R#L330-L401). The excerpts omit executable lines.

```text
# 1.4 DEFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Defensive Four Factors.
# Additionally, for each team and Defensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
# Values for Factors 1 (i.e., Effective Field Goal Percentage [eFG%]) and 4
# (i.e., Free Throw Rate [FT Rate]) are ranked in increasing order (the team
# having the lowest value for the selected statistic is ranked first, the team
# having the highest is ranked last).
# Values for Factors 2 (i.e., Turnovers per Possession [TO Ratio]) and 3 (i.e.,
# Rebounding Percentage [REB%]) are ranked in decreasing order (the team having
# the highest value is ranked first, the team having the lowest is ranked last).

# The two best teams in terms of Defensive Effective Field Goal Percentage
# (eFG% Def) are Trento and Milano (having eFG% Def values of 49.3% and ≈ 49.4%,
# respectively).
# These two teams are the only ones with eFG% Def < 50% among all LBA teams.

# In terms of Defensive Turnover Ratio (TO Ratio Def), Varese is the best
# performing team, with TO Ratio Def = 20.9 (≈ 4 points higher than the
# league-wide average).
# Most notably, Varese is the only team with TO Ratio Def > 20.
# On the other hand, Tortona and Cantù have (by far) the second worst and the
# worst TO Ratio Def values (= 12.9 and ≈ 12.5, respectively, 4 and 4.4 points
# lower than the league-wide average).

# In terms of Defensive Rebounding Percentage (REB% Def), Scafati and Udine are
# (by far) the best performing teams, with REB% Def ≈ 71.9% and ≈ 71.1%,
# respectively (≈ 4.8% and ≈ 4% higher than the league-wide average).
# Most notably, Scafati and Udine are the only two teams with REB% Def > 70%.
# On the other hand, Treviso has the lowest REB% Def of all LBA teams (61.6%,
# ≈ 5.5% lower than the league-wide average).

# In terms of Defensive Free Throw Rate (FT Rate Def), Scafati and Cantù are
# (by far) the best performing team, with FT Rate Def ≈ 18.4 and ≈ 18.5,
# respectively (≈ 8.2 and ≈ 8.1 points lower than the league-wide average).
# Most notably, Scafati and Cantù are the only two teams with FT Rate Def < 20.
# On the other hand, Napoli has (BY FAR) the highest FT Rate Def, with a
# whopping ≈ 43.7 (≈ 17 points higher than the league-wide average).
# Besides Napoli (the only team with FT Rate Def > 40), Reggio Emilia and BC
# Roma are the only teams with FT Rate Def > 30 (≈ 33.6 and ≈ 30.3, respectively,
# ≈ 7 and 3.7 points higher than the league-wide average).

# Pallacanestro Reggiana (Reggio Emilia) ranks:
# 7th in eFG% Def (≈ 52.4%, ≈ 1.1% lower than the league-wide average);
# 3rd in TO Ratio Def (≈ 19.6, ≈ 2.7 higher than the league-wide average);
# 10th in REB% Def (≈ 66.1%, ≈ 1% lower than the league-wide average);
# 15th in FT Rate Def (≈ 33.6, ≈ 7% higher than the league-wide average).

# Save league-wide PACE, ORtg/DRtg, and Four Factors tables as CSVs

# Optional cleanup
```

</details>

<details>
<summary>2. FOCUS ON A SELECTED TEAM (lines 405–418)</summary>

[View in the R script](01_pace_rtgs_ff.R#L405-L418). The excerpts omit executable lines.

```text
# 2. FOCUS ON A SELECTED TEAM ##################################################

# Filter lba_FF so as to only retain statistics related to the team of interest

# Filter lba_FF so as to only retain teams already faced by the team of interest
# during the 2026/2027 LBA regular season so far

# Filter lba_FF so as to only retain teams yet to be faced by the team of
# interest during the 2026/2027 LBA regular season
```

</details>

<details>
<summary>2.1 PACE (lines 425–457)</summary>

[View in the R script](01_pace_rtgs_ff.R#L425-L457). The excerpts omit executable lines.

```text
# 2.1 PACE #####################################################################

# What are the average PACE Off and PACE Def values of the teams already faced
# by the team of interest during the 2026/2027 LBA regular season?
# And what about the teams it yet has to face?

# Store average PACE values for teams already faced by the team of interest in a
# numeric vector

# Average PACE Off = 1.911290 (≈ 1.91)
# Average PACE Def = 1.910212 (≈ 1.91)

# Store average PACE values for teams to be faced by the team of interest in a
# numeric vector

# Average PACE Off = 1.911714 (≈ 1.91)
# Average PACE Def = 1.915454 (≈ 1.92)

# Pallacanestro Reggiana (PACE Off ≈ 1.94, PACE Def = 1.93) seems to play at a
# faster PACE compared to both the teams it already faced and those yet to face.

# Optional cleanup
```

</details>

<details>
<summary>2.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS (lines 461–498)</summary>

[View in the R script](01_pace_rtgs_ff.R#L461-L498). The excerpts omit executable lines.

```text
# 2.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# What are the average ORtg, DRtg, and NRtg values of the teams already faced
# by the team of interest during the 2026/2027 LBA regular season?
# And what about the teams it yet has to face?

# Store average ORtg, DRtg, and NRtg values for teams already faced by the team
# of interest in a numeric vector

# Average ORtg ≈ 113.40
# Average DRtg ≈ 115.01
# Average NRtg ≈ –1.61

# Store average ORtg, DRtg, and NRtg values for teams to be faced by the team of
# interest in a numeric vector

# Average ORtg ≈ 116.18
# Average DRtg ≈ 113.16
# Average NRtg ≈ 3.02

# All Pallacanestro Reggiana Ratings (ORtg ≈ 107.2, DRtg = 111.4, NRtg ≈ –4.16)
# are lower than the respective average values of both the teams it faced and
# those yet to face.

# Optional cleanup
```

</details>

<details>
<summary>2.3 OFFENSIVE FOUR FACTORS (lines 502–548)</summary>

[View in the R script](01_pace_rtgs_ff.R#L502-L548). The excerpts omit executable lines.

```text
# 2.3 OFFENSIVE FOUR FACTORS ###################################################

# What are the average eFG% Off, TO Ratio Off, REB% Off, and FT Rate Off values
# of the teams already faced by the team of interest during the 2026/2027 LBA
# regular season?
# And what about the teams it yet has to face?

# Store average Offensive Four Factor values for teams already faced by the team
# of interest in a numeric vector

# Average eFG% Off ≈ 53.15%
# Average TO Ratio Off ≈ 17.28
# Average REB% Off ≈ 33.25
# Average FT Rate Off ≈ 27.46

# Store average Offensive Four Factor values for teams to be faced by the team
# of interest in a numeric vector

# Average eFG% Off ≈ 54.38%
# Average TO Ratio Off ≈ 16.26
# Average REB% Off ≈ 32.82
# Average FT Rate Off ≈ 25.40

# All Pallacanestro Reggiana Offensive Four Factor values (eFG% Off ≈ 50.91%,
# TO Ratio Off ≈ 17.59, REB% Off ≈ 30.66%, FT Rate Off ≈ 22.76) are lower than
# the respective average values of both the teams it already faced and those yet
# to face, apart from TO Ratio Off.

# Optional cleanup
```

</details>

<details>
<summary>2.4 DEFENSIVE FOUR FACTORS (lines 552–611)</summary>

[View in the R script](01_pace_rtgs_ff.R#L552-L611). The excerpts omit executable lines.

```text
# 2.4 DEFENSIVE FOUR FACTORS ###################################################

# What are the average eFG% Def, TO Ratio Def, REB% Def, and FT Rate Def values
# of the teams already faced by the team of interest during the 2026/2027 LBA
# regular season?
# And what about the teams it yet has to face?

# Store average Defensive Four Factor values for teams already faced by the team
# of interest in a numeric vector

# Average eFG% Def ≈ 53.67%
# Average TO Ratio Def ≈ 16.49
# Average REB% Def ≈ 66.48%
# Average FT Rate Def ≈ 26.11

# Store average Defensive Four Factor values for teams to be faced by the team
# of interest in a numeric vector

# Average eFG% Def ≈ 53.46%
# Average TO Ratio Def ≈ 17.12
# Average REB% Def ≈ 68.27%
# Average FT Rate Def ≈ 26.22

# All Pallacanestro Reggiana Offensive Four Factor values (eFG% Off ≈ 50.91%,
# TO Ratio Off ≈ 17.59, REB% Off ≈ 30.66%, FT Rate Off ≈ 22.76) are lower than
# the respective average values of both the teams it already faced and those yet
# to face, apart from TO Ratio Off.

# Pallacanestro Reggiana eFG% Def (≈ 52.42%) and REB% Def (≈ 66.14%) are lower
# than the respective average values of both the teams it already faced and
# those yet to face.
# In contrast, Pallacanestro Reggiana TO Ratio Def (≈ 19.57) and FT Rate Def
# (≈ 33.63) are higher than the respective average values of both the teams it
# already faced and those yet to face.

# Save team-level PACE, Rating, and Four Factor tables as CSVs

# Optional cleanup
```

</details>

<details>
<summary>3. ALTERNATIVE VISUALIZATION OPTIONS (lines 616–616)</summary>

[View in the R script](01_pace_rtgs_ff.R#L616-L616). The excerpts omit executable lines.

```text
# 3. ALTERNATIVE VISUALIZATION OPTIONS #########################################
```

</details>

<details>
<summary>3.1 RATING CHARTS (lines 619–676)</summary>

[View in the R script](01_pace_rtgs_ff.R#L619-L676). The excerpts omit executable lines.

```text
# 3.1 RATING CHARTS ############################################################

# Apply the custom palette_sel mapping and theme_light() to the PACE and
# ORtg/DRtg plots

    # Color plotted points accordingly

    # Assign the selected colours and omit the redundant team-name legend

# I initially used the line below (in place of 'aes(colour = Team)' and before
# assigning 'lba_list_plots_focus[[i]]' to itself) to color the text layer only
# (mapping it to Team):
# 'lba_list_plots_focus[[i]]$layers[[2]]$mapping$colour <- aes(colour =
# Team)$colour'
# This command modifies the colour mapping of the second layer (that is,
# geom_text_repel(), per BasketballAnalyzeR's documentation).
# Instead, 'aes(colour = Team)' (sets a plot-level mapping that) colors both the
# text and the points (plus, it is much less convoluted than the aforementioned
# command).

# Plot Net Ratings

# Create labels and entries for a custom three-entry legend for the Net Rating
# plot (which also applies to the PACE and ORtg/DRtg plots), featuring red,
# black, and grey dots.
# The first played opponent represents the black category, and the first
# remaining opponent represents the grey category.

# Use ggplot2::scale_colour_manual() to apply the custom palette_sel mapping and
# legend to the Net Rating plot

# In scale_fill_manual(), the 'breaks' argument selects which entries appear in
# the legend, while the 'labels' argument supplies the displayed text.
# In guide_legend(), the 'override.aes' argument controls the legend-key
# appearance; the key dimensions give the swatches a dot layout.

# Optional: plot PACE and ORtg/DRtg focus charts

# Optional: plot the Net Rating focus chart
```

</details>

<details>
<summary>3.2 FOUR FACTOR PLOTS (lines 680–714)</summary>

[View in the R script](01_pace_rtgs_ff.R#L680-L714). The excerpts omit executable lines.

```text
# 3.2 FOUR FACTOR PLOTS ########################################################

# Apply the custom team-to-color mapping and theme_light() to both Four Factors'
# plots

# Apply the custom palette_sel mapping and three-entry legend to the Offensive
# and Defensive Four Factors graphs

# Optional: plot Offensive and Defensive Four Factors focus graphs

# Optional: plot the complete four-panel figure

# Optional: plot the complete five-panel figure (non-optimal).
# The "plot" placed on the second row and third column of the grid is set to
# NULL so as to have an empty space in this area.
```

</details>

<details>
<summary>3.3 SAVE PACE, RATING, AND FOUR FACTOR PLOTS AS PNGs (lines 719–750)</summary>

[View in the R script](01_pace_rtgs_ff.R#L719-L750). The excerpts omit executable lines.

```text
# 3.3 SAVE PACE, RATING, AND FOUR FACTOR PLOTS AS PNGs #########################

# Arrange PACE and Rating focus plots on a 2 × 2 grid via cowplot::plot_grid().

# Arrange team-level and focus Offensive Four Factor plots

# Arrange team-level and focus Defensive Four Factor plots

# Save every visualization as PNG

# Individually store plots to be saved in a distinct list

# Save plots individually as PNGs

# Optional cleanup
```

</details>
