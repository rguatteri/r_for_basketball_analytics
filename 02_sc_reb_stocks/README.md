# Scoring, Rebounding, and Stocks Composition

This analysis uses `BasketballAnalyzeR::barline()` to break down points, rebounds, steals, and blocks. It covers league and opponent averages, each of Reggiana’s nine games, league leaders, and players on Reggiana’s roster.

## Contents

| File/Directory | Purpose |
|---|---|
| [`02_sc_reb_stocks.R`](02_sc_reb_stocks.R) | R script containing the complete analysis |
| [`plots_sc_reb_stocks/`](plots_sc_reb_stocks/) | 18 result PNG figures |
| [`tables_sc_reb_stocks/`](tables_sc_reb_stocks/) | 18 CSV result tables |

## Dependencies and Input Data

[`02_sc_reb_stocks.R`](02_sc_reb_stocks.R) requires `BasketballAnalyzeR`, `dplyr`, and `gridExtra`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), [`tbox_lba_full.csv`](../00_data/tbox_lba_full.csv), [`obox_lba_full.csv`](../00_data/obox_lba_full.csv), and [`pbox_lba.csv`](../00_data/pbox_lba.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Scoring composition:** Break points into points from two-pointers (2 × makes), three-pointers (3 × makes), and free throws. Read the scoring mix alongside effective field-goal percentage, which accounts for three-pointers being worth more than two-pointers.
- **Rebounding composition:** Split total rebounds into offensive and defensive rebounds. Read the team and opponent comparisons alongside offensive rebounding percentage (`REB%`), which puts offensive rebounds in the context of available opportunities.
- **Stocks composition:** Combine steals and blocks as stocks. Use turnover ratio for team and opponent comparisons and turnovers per game for player comparisons; those turnover measures are separate from the stacked bars.

<details>
<summary>Original script comments, by workflow step</summary>

<details>
<summary>Introduction (lines 1–6)</summary>

[View in the R script](02_sc_reb_stocks.R#L1-L6). The excerpts omit executable lines.

```text
# This script leverages the BasketballAnalyzeR::barline() function to compute
# and graphically represent meaningful compositions for all teams competing in
# the 2026/2027 Lega Basket Serie A (LBA) regular season.
# Specifically, the analysis conducted here focuses on scoring, rebounding, and
# steals and blocks (the latter two's composition is sometimes referred to as
# "stocks").
```

</details>

<details>
<summary>Note on BasketballAnalyzeR::barline() (lines 9–32)</summary>

[View in the R script](02_sc_reb_stocks.R#L9-L32). The excerpts omit executable lines.

```text
# Note on BasketballAnalyzeR::barline() ########################################

# BasketballAnalyzeR::barline() can be particularly useful when the bars
# describe a MEANINGFUL COMPOSITION (via the default 'position.bars = "stack"').
# For instance, scoring components (e.g., [2 × P2M] + [3 × P3M] + [FTM]) do add
# meaningfully to PTS.
# As a counter example, stacked shooting percentages do not provide a meaningful
# total, given that it can easily exceed 100%.
# Stacked STL, BLK, and DREB bars are less problematic mathematically, since
# they are all event counts, but their sum is not a recognised measure of
# defensive performance (however, STL's and BLK's–sometimes referred to as
# "stocks"–is).
# Plus, defensive rebounds will tend to dominate other bars' height.

# Additionally, when using side-by-side bars (via 'position.bars = "dodge"'),
# the source code replaces zero-valued bars with a small positive value.
# To verify this behavior, run the code below.
#pbox_reggio <- subset(pbox_lba, Team == "Reggio Emilia" & MIN >= 100)
#barline(data = pbox_reggio, id = "Player", bars = c("P2p", "P3p", "FTp"),
#        line = "PTS", order.by = "MIN", labels.bars = c("2P%", "3P%", "FT%"),
#        position.bars = "dodge",
#        title = "Pallacanestro Reggiana: Player-Level Shooting Percentages")
# 3P% bars for Jaime Echenique and Derek Ogbeide do display a small positive
# value, even though both players didn't even attempt a three-point shot.
```

</details>

<details>
<summary>Note on the visualization approach (lines 35–68)</summary>

[View in the R script](02_sc_reb_stocks.R#L35-L68). The excerpts omit executable lines.

```text
# Note on the visualization approach ###########################################

# Equal-height bars might be more useful than different-height's to investigate
# compositions.
# Even though e.g., (average) points scored by teams could be inferred by
# inspecting bars' height, league-wide percentage figure makes differences in
# (average) two-point, three-point, and free-throw contributions easier to
# inspect without also comparing different total bar heights.
# Plus, sorting bars by e.g., (AVG) PTS still adds value, given that it makes
# the scoring hierarchy immediately readable rather than requiring the reader
# to reconstruct it.
# Instead, sorting bars by another variable (e.g., ORtg) is more demanding
# because the reader must simultaneously interpret composition, the (eFG%) line,
# and an ORtg ranking (whose actual values are not displayed).

# N.B. I verified that when visualized by means of barline plots, (Percentage)
# Scoring Composition is visually identical to the Average (Percentage) Scoring
# Composition.
# That said, I feel Average Scoring is more commonly used than Absolute Scoring,
# hence why I'm using the former for this analysis

# (OLD COMMENT)
# Given that I'm sorting this barline plot's bars (avg_sc_team) by (decreasing)
# points scored, I could (in principle) sort league-wide barline plots' bars by
# (decreasing) points scored as well.
# (However, given that I have team-level ORtg information, I think this is worth
# including in team-level, league-wide barline plots.)
# Plus, in the latter barline plots, points scored by teams can be inferred by
# inspecting bars' height (however, this makes the plot more challenging to
# interpret).

# Someone reading this note and seeing my barline plots (having different-height
# bars) could reasonably ask me: "Then, why didn't you use equal-height bars?"
# Consequently, this note might not be worth including in my final project.
```

</details>

<details>
<summary>Setup (lines 71–212)</summary>

[View in the R script](02_sc_reb_stocks.R#L71-L212). The excerpts omit executable lines.

```text
# Setup ########################################################################

# Load the required packages

# Load the required data sets (replace these paths with real ones)

# Define a character vector storing the name of the team of interest

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in plots' titles

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the season.

# N.B. Teams must be listed based on the (chronological) order they were faced
# by the analyzed team.

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest so far during the season.

# Initialize an empty list to store all plots

# Initialize an empty list to store all tables

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average scoring composition.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game scoring composition of the analyzed team

# Create a custom palette to be used for the barline plot visualizing the
# scoring composition of the 10 best LBA players by per-game points

# Create a custom palette to be used for the barline plot visualizing team-level
# scoring compositions

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average rebounding composition.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game rebounding composition of the analyzed team

# Create a custom palette to be used for the barline plot visualizing the
# rebounding composition of the 10 best LBA players by per-game rebounds

# Create a custom palette to be used for the barline plot visualizing team-level
# rebounding compositions

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average stocks.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game stocks of the analyzed team

# Create a custom palette to be used for the barline plot visualizing the
# rebounding composition of the 10 best LBA players by per-game rebounds

# Create a custom palette to be used for the barline plot visualizing team-level
# stocks

# Output: barline plots.
# Replace these paths with real ones.

# Output: tables.
# Replace these paths with real ones.
```

</details>

<details>
<summary>1. SCORING COMPOSITION ANALYSIS (lines 234–250)</summary>

[View in the R script](02_sc_reb_stocks.R#L234-L250). The excerpts omit executable lines.

```text
# 1. SCORING COMPOSITION ANALYSIS ##############################################

# Investigating scoring composition might provide information on which is the
# main point source of a given team and/or player.
# Similar insights might be provided by percentage scoring composition (i.e.,
# the percentage of 2-point, 3-point, and free-throw scoring over total points
# scored).
# Most notably, when percentage scoring composition is visualized by means of
# barline plots, the latter's bars all have the same height (on the other hand,
# such plots lack information on the actual points scored by a given team and/or
# player).
# Furthermore, the analysis of (percentage) scoring composition can be combined
# with that of PACE, ORtg/DRtg, and/or Four Factors.

# Absolute scoring composition answers “How much scoring came from each source?”
# Percentage scoring composition answers “How is this team’s or player’s scoring
# distributed?”
```

</details>

<details>
<summary>1.1 AVERAGE SCORING COMPOSITION ANALYSIS OF LBA TEAMS (lines 253–419)</summary>

[View in the R script](02_sc_reb_stocks.R#L253-L419). The excerpts omit executable lines.

```text
# 1.1 AVERAGE SCORING COMPOSITION ANALYSIS OF LBA TEAMS ########################

# Define a function to compute and rank the average scoring composition for
# all teams and their opponents; also include eFG%-related information

# Define a function to create a barline plot of the average scoring composition
# for all teams and their opponents, highlighting the team of interest, the
# teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average points scored.
# The gray line indicates the eFG% of each team (whose scale is on the right
# vertical axis).

    # This aes() call overrides the default color mapping.
    # case_when() keeps the analysed team separate from both opponent categories
    # interaction() produces names matching the palette (e.g.,"AVG FTS | Faced")

# N.B. The source code of BasketballAnalyzeR::barline() explicitly sets the name
# of the y-axis to "Variables" (via 'scale_y_continuous(name = "Variables")').
# Consequently, using e.g., 'labs(y = "Average Points Scored")' (as I initially
# did) does not override that explicitly assigned scale name.
# To address this issue and assign a more meaningful label to the y-axis, one
# can specify the axis title via guides().

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced

# Pallacanestro Reggiana scores ≈ 83.3 points per game, ranking 12th league-wide.
# On average, ≈ 39.8 of these ≈ 83.3 points per game come from 2-pointers (11th
# league-wide), ≈ 28.3 come from 3-pointers (8th league-wide), and ≈ 15.2 from
# free throws (third-worst league wide and leading only Scafati and Udine, both
# averaging ≈ 14.8 points from free throws).
# It is worth noting that on average, Pallacanestro Reggiana attempts 30 threes
# per game (6th league-wide), yet it only shoots with ≈ 31.5% from the 3-point
# line (second-worst league-wide and leading only Udine, which is shooting with
# ≈ 29.3% from the 3-point line).
# Additionally, it only averages ≈ 21.6 free throw attempts per game
# (fourth-worst league-wide, tied with Napoli and leading only BC Roma and Udine
# with ≈ 19.2 and 18.9, respectively), converting them with FT% ≈ 70.6%
# (third-worst league-wide and leading only Varese and Scafati, shooting with
# ≈ 70.5% and 65.5%, respectively, from the free throw line).
# Overall, Pallacanestro Reggiana shoots with an eFG% ≈ 50.9% (third-worst
# league-wide and leading only Udine and Cantù, which are shooting with eFG% ≈ 
# 49.3% and ≈ 49.2%, respectively).

# A peculiar situation involves Treviso, averaging ≈ 90.8 points per game (5th
# league-wide).
# Treviso scores from and shoots the most 2-pointers among all LBA teams (AVG
# P2S ≈ 47.8, tied with Bologna; AVG P2A ≈ 44.9), while scoring the less
# 3-pointers league-wide (≈ 22.7) and leading only Scafati in terms of average
# 3-pointers attempted (≈ 23.4).
# Additionally, ranks second in average points scored from free throws (≈ 20.3,
# trailing only Trieste) and first in average free throws attempted (≈ 28.3).

# Pallacanestro Reggiana concedes = 86 points per game, therefore being the 6th
# best defense league-wide in terms of this statistic.
# On average, ≈ 33.8 of these 86 points per game come from 2-pointers (the
# second-least league-wide, trailing only Napoli's ≈ 33.1), ≈ 31.3 come from
# 3-pointers (the fourth-most league-wide, only behind Tortona, Scafati, and BC
# Roma, allowing ≈ 31.7, ≈ 33.3, and 37, respectively), and ≈ 20.9 from free
# throws (the third-most league-wide, tied with BC Roma and only behind Napoli,
# conceding ≈ 25.2).
# Most notably, Pallacanestro Reggiana concedes the second-least 2-point
# attempts per game, with ≈ 31.4 (only Napoli allows less, with ≈ 30.2).
# On the other hand, it allows its opponents the third-most 3-point attempts per
# game (≈ 30.7; only BC Roma and Treviso concede most, with ≈ 30.9 and 32.8,
# respectively), as well as the third-most free throw attempts per game (≈ 27.2;
# only BC Roma and Napoli concede most, with ≈ 27.9 and ≈ 31.3, respectively),
# and the third-highest free-throw percentage (≈ 76.7%; only Maxima Roma and
# Napoli concede the most, with ≈ 80.3% and ≈ 80.5%, respectively).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[1]]), the team is trailing in every statistical category, apart
# from per-game 3-point attempts.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[2]]), the team is leading in every statistical category, apart
# from average points scored and attempted from 3-pointers attempts and
# free-throw-related statistics.

# Optional cleanup
```

</details>

<details>
<summary>1.2 GAME-BY-GAME SCORING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM (lines 423–627)</summary>

[View in the R script](02_sc_reb_stocks.R#L423-L627). The excerpts omit executable lines.

```text
# 1.2 GAME-BY-GAME SCORING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ######

# Compute the game-by-game scoring composition of both the team of interest and
# its opponents for all games played by the team of interest during the
# 2026/2027 LBA regular season so far

# Define a function to create a barline plot of the scoring composition of both
# the team of interest and its opponents for all games played by the team of
# interest during the 2026/2027 LBA regular season

# Retain selected statistics for the team of interest and the teams it faced

# Interestingly, the two best offensive shooting performances of Pallacanestro
# Reggiana in terms of eFG% (≈ 58.1% on Round 8 and ≈ 61.4% on Round 9, against
# Varese and Trieste, respectively) came right after the two worst ones (≈ 35.4%
# on Round 6 and ≈ 45.8% on Round 7, against Treviso and Venezia, respectively).
# These four performances were indeed accompanied by an increasing number of
# points scored (68, 78, 84, and 94).
# Most notably, over Rounds 7, 8, and 9, the number of points scored from
# 2-pointers kept decreasing (54, 48, and 42, respectively; first, second, and
# 4th best, respectively), while the number of points scored from 3-pointers
# kept increasing (12, 24, and 39, respectively; worst, 6th, and best,
# respectively).

# Between Round 5 and Round 8, Pallacanestro Reggiana conceded an increasingly
# higher eFG% (≈ 39.8%, ≈ 44.6%, ≈ 47.6%, and ≈ 69.4%, against Cantù, Treviso,
# Venezia, and Varese, respectively; the latter is the best performance among
# the opponents faced so far).

# Optional cleanup

# 1.3 PLAYER AVERAGE SCORING COMPOSITION ANALYSIS: 10 BEST LBA SCORERS (PPG)####

# Compute the average scoring composition for players who played at least five
# games over the 2026/2027 LBA regular season so far, and retain the 10 best LBA
# scorers (i.e., scoring the most points-per-game)

# Define a function to create a barline plot of the scoring composition for the
# 10 best LBA scorers

# Retain selected statistics for the 10 best LBA scorers

# Treviso and Trieste feature two players each among the ten best LBA scorers
# (DeWayne Russel and JP Macura for Treviso, Lajae Jones and Langston Galloway
# for Trieste).

# On average, the two best LBA scorers (Quincy Olivari and Hunter Hale,
# averaging ≈ 21.6 and ≈ 21.2 points per game, respectively) both score 12
# points from 3-pointers (the most league-wide) on ≈ 9.3 and ≈ 10.3 attempts per
# game, respectively (second-most and the most league-wide, respectively).
# Additionally, they average 4 and ≈ 4.1 points scored from free throws,
# respectively (third-most and second-most league-wide, respectively).
# Notably, Olivari shoots with eFG% ≈ 57.7% (third-highest among the 10 best LBA
# scorers, trailing only Jahmi'us Ramsey and Charlie Moore, which are shooting
# with eFG% ≈ 59.6% and ≈ 59.5%, respectively).

# Interestingly, DeWayne Russel scores ≈ 9.8 of his ≈ 18.9 points per game
# (third-best LBA scorer) from 2-pointers (the second-most league-wide), on
# ≈ 9.1 2-point attempts per game (also the second-most league-wide).

# N.B. Jaylen Barford is Pallacanestro Reggiana best scorer and the 12th best
# scorer league-wide, averaging 16 points per game.

# Optional cleanup

# 1.4 PLAYER AVERAGE SCORING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ####

# Compute the average scoring composition for all players of the team of
# interest who played at least five games over the 2026/2027 LBA regular season

# Create a barline plot of the scoring composition for all players of the team
# of interest

# Retain selected statistics

# Jaylen Barford leads Pallacanestro Reggiana players included in the analysis
# in average points scored,  with 16 points per game (12th league-wide).
# Additionally, he is the only player of this subset currently averaging more
# than 10 points per game along with Riccardo Visconti (scoring 11 PPG).
# Barford also leads in average points scored from 2-pointers with ≈ 8.2,
# followed by Jaime Echenique with ≈ 7.8 (whose scoring is overwhelmingly from
# two-pointers).
# The same goes for average 2-pointers attempted, with ≈ 8.8 and ≈ 5.8,
# respectively.
# Echenique records the highest percentage of 2-pointers scored with ≈ 67.4%,
# followed by Luca Severini and Tomas Woldetensae, both tied at ≈ 66.7%.
# However, the latter two average a much lower number of 2-pointers attempted,
# with ≈ 1.3 and ≈ 1.2, respectively).
# Specifically, Severini has a substantially more 3-point-oriented scoring
# profile, as he leads in average points scored from 3-pointers with ≈ 5.7,
# followed by Barford and Visconti with ≈ 5.3 and 5, respectively.
# However, the highest percentage of 3-pointers scored belongs to Lorenzo
# Uglietti with ≈ 54.5% (although on a limited average number of 3-pointers
# attempted, with ≈ 1.2), followed by Severini and Visconti with ≈ 41.5% and
# ≈ 34.1%, respectively.

# N.B. Plotting the percentage scoring composition would remove the size of the
# scoring contribution.
# In player-level barline plots, Tomas Woldetensae receives the same visual
# space as Jaylen Barford despite a much smaller scoring total.
# That is not an error: it means the percentage figure needs context (total
# points in labels, a companion absolute figure, or a clearly stated inclusion
# threshold).

# Optional cleanup
```

</details>

<details>
<summary>2. REBOUNDING COMPOSITION ANALYSIS (lines 631–631)</summary>

[View in the R script](02_sc_reb_stocks.R#L631-L631). The excerpts omit executable lines.

```text
# 2. REBOUNDING COMPOSITION ANALYSIS ###########################################
```

</details>

<details>
<summary>2.1 AVERAGE REBOUNDING COMPOSITION ANALYSIS OF LBA TEAMS (lines 634–768)</summary>

[View in the R script](02_sc_reb_stocks.R#L634-L768). The excerpts omit executable lines.

```text
# 2.1 AVERAGE REBOUNDING COMPOSITION ANALYSIS OF LBA TEAMS #####################

# Define a function to compute and rank the average rebounding composition for
# all teams

# Compute Possessions, PACE, ORtg/DRtg, and Four Factors for all teams

# Include REB%-Off-related information

# Define a function to create a barline plot of the average rebounding
# composition for all teams and their opponents, highlighting the team of
# interest, the teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average number of total
# rebounds.
# The gray line indicates the REB% of each team (whose scale is on the right
# vertical axis).

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced

# Pallacanestro Reggiana collects ≈ 35.8 rebounds per game (5th-worst
# league-wide and leading only Cantù, Tortona, Scafati, and Napoli, which
# average ≈ 35.4, 35, ≈ 34.1, and 33 rebounds per game, respectively).
# Of these ≈ 35.8 rebounds per game, ≈ 12.3 are offensive rebounds (8th
# league-wide), and ≈ 23.4 are defensive rebounds (4th-worst league-wide and
# leading only Scafati, Varese, and Napoli, which average ≈ 23.3, ≈ 23.1, and
# ≈ 21.7 offensive rebounds per game, respectively).
# Additionally, Pallacanestro Reggiana has REB% Off ≈ 30.7% (4th-worst
# league-wide and leading only Scafati, Tortona, and Cantù, which have REB% Off
# 30.6%, ≈ 29.4%, and ≈ 26.6%, respectively; notably, Tortona and Cantù are the
# only teams with REB% Off < 30%).

# The team with the highest REB% Off is (by far) Verona, recording REB% Off ≈
# 40.7% (the only one recording REB% Off > 40% and ≈ 4.8 percentage points
# higher than Treviso, recording the second-highest REB% Off = 35.9%).
# Indeed Verona and Treviso average the most offensive rebounds per game, with
# ≈ 14.8 and 14, respectively.

# Pallacanestro Reggiana is tied with Treviso for the highest number of rebounds
# conceded to the opponents (≈ 39.9).
# Of these, 12 are offensive rebounds (8th league-wide, tied with Maxima Roma),
# and ≈ 27.9 are defensive rebounds (the worst league-wide).
# Additionally, Pallacanestro Reggiana concedes REB% Off ≈ 33.9% (7th-highest
# league-wide).

# On the other side, Verona is the team conceding the lowest number of rebounds
# (≈ 32.3) and defensive rebounds (≈ 21.6) to the opponents, along with the
# third-lowest number of offensive rebounds (≈ 10.8, trailing only Udine and
# Scafati with ≈ 10.3 and ≈ 9.1, respectively).
# Udine and Scafati are indeed the team conceding the lowest REB% Off to their
# respective opponents (≈ 28.9% and ≈ 28.1%, respectively), and the only ones
# conceding REB% Off < 30%. 

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[7]]), the team is trailing in every statistical category, apart
# from per-game offensive rebounds grabbed.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[8]]), the team is leading (i.e., conceding more) in every
# statistical category, apart from per-game offensive rebounds allowed.

# Optional cleanup
```

</details>

<details>
<summary>2.2 GAME-BY-GAME REBOUNDING COMPOSITION: FOCUS ON A SELECTED TEAM (lines 773–944)</summary>

[View in the R script](02_sc_reb_stocks.R#L773-L944). The excerpts omit executable lines.

```text
# 2.2 GAME-BY-GAME REBOUNDING COMPOSITION: FOCUS ON A SELECTED TEAM ############

# Retrieve opponents' and teams' DREB (needed to compute game-level REB% Off and
#REB% Def, respectively) and store them in a numeric vector

# Compute the rebounding composition for all games played by a team of interest
# during the 2026/2027 LBA regular season so far

# Retain selected statistics for the team of interest and the teams it faced

# Define a function to create a barline plot of the rebounding composition of
# both the team of interest and its opponents for all games played by the team
# of interest during the 2026/2027 LBA regular season

# Against Treviso (Round 6), Pallacanestro Reggiana recorded the best rebounding
# performance, as it grabbed the most rebounds (53), offensive rebounds (22), and
# defensive rebounds (31), while also recording the best REB% Off (≈ 42.3%).
# The (arguably) worst performance came against Verona (Round 4), where
# Pallacanestro Reggiana grabbed the least rebounds (24) and defensive rebounds
# (15), the third-least offensive rebounds (9, tied with Varese on Round 8),
# and recorded the second-lowest REB% Off (≈ 25.7%, leading only that against
# Tortona on Round 3, with ≈ 19.5%) while conceding the highest REB% Off
# (≈ 46.4%).

# Optional cleanup

# 2.3 PLAYER AVERAGE REBOUNDING COMPOSITION ANALYSIS: 10 BEST LBA REBOUNDERS (RPG)####

# Compute the average rebounding composition for players who played at least
# five games over the 2026/2027 LBA regular season so far, and retain the 10
# best LBA rebounders (i.e., averaging the most rebounds-per-game)

# Define a function to create a barline plot of the rebounding composition for
# the 10 best LBA rebounders

# N.B. REB% Off cannot be computed at player-level with the data available

# Retain selected statistics for the 10 best LBA rebounders

# Mike Tobey (Verona) and Lajae Jones (Trieste) are (by far) the best LBA
# rebounders, averaging ≈ 10.4 and ≈ 9.1 rebounds per game, respectively.
# Most notably, Tobey (the only LBA player averaging more than 10 rebounds per
# game) also ranks first in offensive rebounds per game league-wide (≈ 4.2),
# followed by Skylar Spencer with ≈ 3.1 (which is the 4th-best LBA rebounder,
# averaging ≈ 6.6 rebounds per game).
# As for Jones, he ranks first in terms of average defensive rebounds with ≈ 6.6,
# followed by Tobey with ≈ 6.2.
# It is worth noting that Jones is also among the 10 best LBA scorers, ranking
# 5th.

# N.B. Derek Ogbeide is Pallacanestro Reggiana best rebounder and the 12th best
# rebounder league-wide, averaging ≈ 5.9 rebounds per game.

# Optional cleanup

# 2.4 PLAYER AVERAGE REBOUNDING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ####

# Compute the average rebounding composition for all players of the team of
# interest who played at least five games over the 2026/2027 LBA regular season

# Create a barline plot of the rebounding composition for all players of the
# team of interest

# Retain selected statistics

# Derek Ogbeide leads Pallacanestro Reggiana players included in the analysis
# in average rebounds (≈ 5.9, 12th league-wide), followed by JT Thor and Luca
# Severini with 4 and ≈ 3.8, respectively.
# Ogbeide also leads the players included in the analysis in average defensive
# rebounds with ≈ 4.4, followed by Jaime Echenique (≈ 2.9) and Speedy Smith (2.8).
# Severini leads the players included in the analysis in average offensive
# rebounds with ≈ 1.8, followed by Ogbeide (1.5), Thor, and Lorenzo Uglietti
# (the latter two tied at ≈ 1.3).

# The contribution of Echenique (one of the team's two centers, along with
# Ogbeide) to the team's rebounding performance has likely been slowed down by a
# recent injury, forcing him to play limited minutes over the last few games
# (and miss Round 8's game against Varese altogether).

# Optional cleanup
```

</details>

<details>
<summary>3. STEALS AND BLOCKS COMPOSITION ("STOCKS") ANALYSIS (lines 949–949)</summary>

[View in the R script](02_sc_reb_stocks.R#L949-L949). The excerpts omit executable lines.

```text
# 3. STEALS AND BLOCKS COMPOSITION ("STOCKS") ANALYSIS #########################
```

</details>

<details>
<summary>3.1 AVERAGE STOCKS ANALYSIS OF LBA TEAMS (lines 952–1086)</summary>

[View in the R script](02_sc_reb_stocks.R#L952-L1086). The excerpts omit executable lines.

```text
# 3.1 AVERAGE STOCKS ANALYSIS OF LBA TEAMS #####################################

# Define a function to compute and rank the average stocks for all teams

# Include information related to the TO Ratio

# Define a function to create a barline plot of the average stocks composition
# for all teams and their opponents, highlighting the team of interest, the
# teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average number of
# stocks.
# The gray line indicates the TO Ratio of each team (whose scale is on the right
# vertical axis).

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced

# Pallacanestro Reggiana ranks second league-wide in terms of average number of
# steals and blocks combined with ≈ 10.9 (trailing only Milano with ≈ 11.7).
# Specifically, it averages ≈ 7.9 steals per game (the second-most league-wide,
# trailing only Varese with 8) and 3 blocks per game (the 5th-most league-wide,
# tied with Cantù and trailing Trieste, Verona, Bologna, and Milano with ≈ 3.1,
# ≈ 3.3, ≈ 3.6, and ≈ 4.1, respectively).
# Besides Milano and Pallacanestro Reggiana, the only other LBA team averaging
# more than 10 STOCKS per game is Varese (≈ 10.6).

# On the other side, Tortona is (by far) last league-wide in terms of average
# number of steals and blocks combined (≈ 5.2, ≈ 2.3 less than Maxima Roma, the
# second-worst team with ≈ 7.6).
# Specifically, it averages ≈ 3.9 steals per game (the worst league-wide), and
# ≈ 1.3 blocks per game (the second-worst league-wide, leading only Maxima Roma
# with ≈ 0.9).

# As for turnovers, Pallacanestro Reggiana records the 6th-highest average
# number of turnovers per game with ≈ 13.7 (along with the 7th-highest TO Ratio
# with ≈ 17.6).
# Trento records the most turnovers per game with ≈ 16.8 (along with the highest
# TO Ratio league-wide with ≈ 21.7, the only LBA team with TO Ratio > 20).
# To make up for its STOCKS-related struggles, Tortona records the lowest
# average number of turnovers per game with ≈ 10.3 (along with the lowest TO
# Ratio league-wide with 13.96, the only LBA team with TO Ratio < 14).

# As for opponents' statistics, Pallacanestro Reggiana concedes the 9th-highest
# (7th-lowest) average number of steals and blocks combined with ≈ 8.9 (tied
# with Trieste).
# Specifically, it concedes ≈ 6.9 steals per game (6th-most league-wide) and 2
# blocks per game (third-least league-wide, tied with Maxima Roma and trailing
# only Bologna and Venezia with ≈ 1.7 and ≈ 1.6, respectively).
# Additionally, it forces ≈ 15.1 opponents' turnovers per game, the second-most
# league-wide (trailing only Varese with ≈ 16.3), resulting in an opponents'
# TO Ratio ≈ 19.6 (third-highest league-wide, trailing only Napoli and Varese
# with ≈ 19.9 and 20.9, respectively; notably, Varese is the only LBA team
# forcing an opponents' TO Ratio > 20).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[13]]), the team is leading in every statistical category.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[14]]), the team is leading (i.e., conceding more) in per-game
# steals and TO Ratio, and trailing (i.e., conceding less) in per-game blocks.

# Optional cleanup
```

</details>

<details>
<summary>3.2 GAME-BY-GAME STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM (lines 1091–1173)</summary>

[View in the R script](02_sc_reb_stocks.R#L1091-L1173). The excerpts omit executable lines.

```text
# 3.2 GAME-BY-GAME STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM ###################

# Filter tbox_lba_full for the team of interest

# Retrieve the number of team and opponents' TOV for each game played by the
# team of interest (needed to compute game-level TO Ratio Off) and store them in
# a numeric vector

# Compute the number of possessions both for the team of interest and the teams
# it faced (needed to compute game-level TO Ratio Off and TO Ratio Def,
# respectively) for each game played by the team of interest, and store them in
# a numeric vector

# Define a function to compute stocks for all games played by a team of interest
# during the 2026/2027 LBA regular season so far

# Create a barline plot of the stocks for all games played by the team of
# interest during the 2026/2027 LBA regular season so far

# Over the last four games, Pallacanestro Reggiana recorded increasingly more
# steals (4, 6, 8, and 12).
# Specifically, on Round 9 (against Trieste), it recorded its season-best
# performance in terms of both steals (12) and blocks (5, tied with Round 2 and
# 6 against Napoli and Treviso, respectively).
# On the other side, it also recorded the second-highest number of turnovers in
# a single game (18, behind Round 1's 19 only).
# Additionally, on Round 3 (against Trieste), Pallacanestro Reggiana recorded
# just five turnovers, with a TO Ratio of just ≈ 6.5 (both season-lows).
# Furthermore, on Round 1 (against Trieste), it managed to suffer no blocks (the
# only such instance so far).

# Optional cleanup
```

</details>

<details>
<summary>3.3 PLAYER AVERAGE STOCKS ANALYSIS: 10 BEST LBA PLAYERS (lines 1178–1240)</summary>

[View in the R script](02_sc_reb_stocks.R#L1178-L1240). The excerpts omit executable lines.

```text
# 3.3 PLAYER AVERAGE STOCKS ANALYSIS: 10 BEST LBA PLAYERS ######################

# Compute the average stocks for players who played at least five games over the
# 2026/2027 LBA regular season so far, and retain the 10 best LBA players by
# average stocks (i.e., averaging the highest sum of per-game steals and blocks)

# Define a function to create a barline plot of the rebounding composition for
# the 10 best LBA rebounders; also include TOV-related information

# N.B. TO Ratio cannot be computed at player-level with the data available

# Retain selected statistics for the 10 best LBA scorers

# Lajae Jones leads the league (by a fair margin) in average STOCKS per game
# (≈ 3.4), further confirming his impact on both ends of the court (indeed he
# ranks among the 10 best LBA players in both points and rebounds per game).
# Specifically, he averages ≈ 1.8 steals per game (4th league-wide) and leads
# the league in blocks per game with ≈ 1.7.
# Furthermore, he records just ≈ 1.2 turnovers per game, the second-least among
# STOCKS leaders (tied with Ze'Rik Onyema) and trailing only John Brown with 1.

# A similar impact is provided by JP Macura (≈ 2.4 STOCKS per game, third
# league-wide) and Charlie Moore (≈ 1.9 STOCKS per game, 8th league-wide), both
# ranking among the 10 best LBA scorers.
# Most notably, Macura leads the league in steals per game with ≈ 2.1, while
# Moore averages the most turnovers per game league-wide with ≈ 4.6.
# The latter also recorded no blocks so far in the season, the only such player
# among STOCKS leaders.

# Ze'Rik Onyema (≈ 1.9 STOCKS per game, 6th league-wide and tied with JT Thor)
# and Skylar Spencer (≈ 1.8 STOCKS per game, 9th league-wide and tied with three
# other players) both rank among the 10 best LBA rebounders.

# JT Thor leads Pallacanestro Reggiana in average STOCKS per game with ≈ 1.9
# (6th league-wide and tied with Onyema).
# Most notably, he averages 1 block per game, 6th league-wide and tied with
# other five players, among which there is his teammate Jaime Echenique.

# Optional cleanup
```

</details>

<details>
<summary>3.4 PLAYER AVERAGE STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM (lines 1244–1278)</summary>

[View in the R script](02_sc_reb_stocks.R#L1244-L1278). The excerpts omit executable lines.

```text
# 3.4 PLAYER AVERAGE STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM #################

# Compute the average stocks for all players of the team of interest who played
# at least five games over the 2026/2027 LBA regular season

# Create a barline plot of the average stocks for all players of the team of
# interest; also include TOV-related information

# Retain selected statistics

# (Besides JT Thor's STOCKS profile, already discussed in Section 3.3) Four
# Pallacanestro Reggiana players recorded no blocks so far in the season (Speedy
# Smith, Riccardo Visconti, Lorenzo Uglietti, and Rob Edwards), consistent with
# their point-/scoring-guard roles.
# Smith leads the team in average steals per game with 1.4 (however, it is worth
# noting he played just five out of nine possible games because of multiple
# injuries).

# Optional cleanup
```

</details>

<details>
<summary>SAVE PLOTS AS PNGs, AND TABLES AS CSVs (lines 1283–1319)</summary>

[View in the R script](02_sc_reb_stocks.R#L1283-L1319). The excerpts omit executable lines.

```text
# SAVE PLOTS AS PNGs, AND TABLES AS CSVs #######################################

# Change the line colour to blue

# Modify the title of selected barline plots

# Hide the line and its secondary axis in both player-rebounding plots

# Save plots as PNGs

# Save tables as CSVs

# Optional cleanup
```

</details>

</details>

<a name="how-to-run"></a>

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> Keep `teams_faced` in chronological order when changing the focus team. The stocks leaderboard includes 12 players because the rank filter retains ties.

<a name="results-and-interpretation"></a>

# Results

## Scoring Composition

The stacked bars distinguish points from two-pointers, three-pointers, and free throws. The line shows effective field-goal percentage (eFG%): it measures shooting efficiency, not the share of points from any one source.

### Team scoring

Pallacanestro Reggiana scored 83.33 points per game, below both the teams already faced (87.48) and those still to face (89.76). Its 50.91% eFG was also below both groups.

Average team scoring composition ([`01_avg_sc_lba.png`](plots_sc_reb_stocks/01_avg_sc_lba.png)); Team scoring: Reggiana and opponent groups ([`01_avg_sc_lba_focus.csv`](tables_sc_reb_stocks/01_avg_sc_lba_focus.csv)).

![Average team scoring composition](plots_sc_reb_stocks/01_avg_sc_lba.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 83.33 | 39.78 | 36.89 | 53.92 | 28.33 | 30 | 31.48 | 15.22 | 21.56 | 70.62 | 50.91 |
| Teams Faced | 87.48 | 40.07 | 37.09 | 54.01 | 29.44 | 28.30 | 34.53 | 17.96 | 24.28 | 74.07 | 53.15 |
| Teams Yet To Face | 89.76 | 42.59 | 38.80 | 54.88 | 30.22 | 28.06 | 36.08 | 16.94 | 22.37 | 75.87 | 54.38 |

### Opponent scoring

Opponents scored 86.00 points per game against Reggiana. They scored fewer points from two-pointers than Reggiana did (33.78 versus 39.78), but more from three-pointers (31.33 versus 28.33) and free throws (20.89 versus 15.22).

Average scoring composition against each team ([`02_avg_sc_lba_opp.png`](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)); Scoring against: Reggiana and opponent groups ([`02_avg_sc_lba_opp_focus.csv`](tables_sc_reb_stocks/02_avg_sc_lba_opp_focus.csv)).

![Average scoring composition against each team](plots_sc_reb_stocks/02_avg_sc_lba_opp.png)

| Team | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pallacanestro Reggiana | 86 | 33.78 | 31.44 | 53.71 | 31.33 | 30.67 | 34.06 | 20.89 | 27.22 | 76.73 | 52.42 |
| Teams Faced | 88.64 | 42.17 | 38.60 | 54.66 | 29.33 | 28.05 | 34.98 | 17.14 | 23.26 | 73.38 | 53.67 |
| Teams Yet To Face | 87.57 | 40.44 | 37.43 | 54 | 29.89 | 28.31 | 35.13 | 17.24 | 22.96 | 75.11 | 53.46 |

### Reggiana game by game

Reggiana’s shooting was most efficient against Trieste in Round 9: 61.4% eFG and 39 points from three-pointers. Against Treviso in Round 6, it scored just 15 points from three-pointers on 33 attempts and finished with 68 points.

Reggiana scoring by game ([`03_gbg_sc_team.png`](plots_sc_reb_stocks/03_gbg_sc_team.png)); Reggiana scoring by game ([`03_gbg_sc_team.csv`](tables_sc_reb_stocks/03_gbg_sc_team.csv)).

![Reggiana scoring by game](plots_sc_reb_stocks/03_gbg_sc_team.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 78 | 30 | 32 | 46.90 | 39 | 36 | 36.10 | 9 | 14 | 64.30 | 50.70 |
| 2 - Napoli | 93 | 26 | 29 | 44.80 | 39 | 32 | 40.60 | 28 | 38 | 73.70 | 53.30 |
| 3 - Tortona | 93 | 46 | 38 | 60.50 | 24 | 29 | 27.60 | 23 | 30 | 76.70 | 52.20 |
| 4 - Verona | 81 | 40 | 35 | 57.10 | 30 | 30 | 33.30 | 11 | 16 | 68.80 | 53.80 |
| 5 - Cantù | 81 | 36 | 41 | 43.90 | 33 | 28 | 39.30 | 12 | 18 | 66.70 | 50 |
| 6 - Treviso | 68 | 36 | 39 | 46.20 | 15 | 33 | 15.20 | 17 | 27 | 63 | 35.40 |
| 7 - Venezia | 78 | 54 | 42 | 64.30 | 12 | 30 | 13.30 | 12 | 15 | 80 | 45.80 |
| 8 - Varese | 84 | 48 | 38 | 63.20 | 24 | 24 | 33.30 | 12 | 19 | 63.20 | 58.10 |
| 9 - Trieste | 94 | 42 | 38 | 55.30 | 39 | 28 | 46.40 | 13 | 17 | 76.50 | 61.40 |

### Opponents game by game

Varese and Napoli each scored 99 against Reggiana, but in different ways. Varese scored 42 points from beyond the arc; Napoli scored 31 at the free-throw line.

Reggiana opponents’ scoring by game ([`04_gbg_sc_team_opp.png`](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)); Reggiana opponents’ scoring by game ([`04_gbg_sc_opp.csv`](tables_sc_reb_stocks/04_gbg_sc_opp.csv)).

![Reggiana opponents’ scoring by game](plots_sc_reb_stocks/04_gbg_sc_team_opp.png)

| Opponent | PTS | P2S | P2A | P2% | P3S | P3A | P3% | FTM | FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 - Trento | 83 | 24 | 22 | 54.55 | 36 | 38 | 31.58 | 23 | 27 | 85.19 | 50 |
| 2 - Napoli | 99 | 38 | 31 | 61.29 | 30 | 27 | 37.04 | 31 | 36 | 86.11 | 58.60 |
| 3 - Tortona | 86 | 40 | 40 | 50 | 30 | 25 | 40 | 16 | 22 | 72.73 | 53.80 |
| 4 - Verona | 94 | 38 | 29 | 65.52 | 33 | 33 | 33.33 | 23 | 29 | 79.31 | 57.30 |
| 5 - Cantù | 60 | 36 | 39 | 46.15 | 15 | 25 | 20 | 9 | 19 | 47.37 | 39.80 |
| 6 - Treviso | 81 | 28 | 35 | 40 | 30 | 30 | 33.33 | 23 | 30 | 76.67 | 44.60 |
| 7 - Venezia | 83 | 30 | 31 | 48.39 | 30 | 32 | 31.25 | 23 | 31 | 74.19 | 47.60 |
| 8 - Varese | 99 | 44 | 30 | 73.33 | 42 | 32 | 43.75 | 13 | 20 | 65 | 69.40 |
| 9 - Trieste | 89 | 26 | 26 | 50 | 36 | 34 | 35.29 | 27 | 31 | 87.10 | 51.70 |

### League scoring leaders

Quincy Olivari and Hunter Hale each averaged 12 points from three-pointers, helping them lead the league at 21.56 and 21.22 points per game. Third-ranked DeWayne Russell relied more heavily on two-pointers: 9.78 of his 18.89 points per game.

Scoring profiles of the league’s leading scorers ([`05_avg_sc_lba_players_top10.png`](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)); League scoring leaders ([`05_avg_sc_lba_players_top10.csv`](tables_sc_reb_stocks/05_avg_sc_lba_players_top10.csv)).

![Scoring profiles of the league’s leading scorers](plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png)

| Player | Team | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Quincy Olivari | Trento | 9 | 21.56 | 5.56 | 5.89 | 47.17 | 12 | 9.33 | 42.86 | 4 | 4.89 | 81.82 | 57.66 |
| Hunter Hale | Varese | 9 | 21.22 | 5.11 | 6 | 42.59 | 12 | 10.33 | 38.71 | 4.11 | 4.78 | 86.05 | 52.38 |
| DeWayne Russell | Treviso | 9 | 18.89 | 9.78 | 9.11 | 53.66 | 5.33 | 5.22 | 34.04 | 3.78 | 4.22 | 89.47 | 52.71 |
| JP Macura | Treviso | 9 | 18.22 | 8 | 7.33 | 54.55 | 7 | 6.89 | 33.87 | 3.22 | 4 | 80.56 | 52.73 |
| Lajae Jones | Trieste | 9 | 18.22 | 6 | 6.56 | 45.76 | 8.67 | 8.22 | 35.14 | 3.56 | 4.67 | 76.19 | 49.62 |
| Jahmi'us Ramsey | Napoli | 7 | 17.71 | 6.57 | 6.14 | 53.49 | 7.71 | 5.86 | 43.90 | 3.43 | 3.86 | 88.89 | 59.52 |
| Niccolò Mannion | BC Roma | 9 | 17.67 | 6.89 | 5.67 | 60.78 | 7.33 | 6.67 | 36.67 | 3.44 | 3.89 | 88.57 | 57.66 |
| Raequan Battle | Udine | 9 | 17.33 | 7.11 | 6.33 | 56.14 | 6.33 | 7.67 | 27.54 | 3.89 | 4.33 | 89.74 | 48.02 |
| Langston Galloway | Trieste | 9 | 16.78 | 3.78 | 4.78 | 39.53 | 10 | 8 | 41.67 | 3 | 3.44 | 87.10 | 53.91 |
| Charlie Edward Moore | Scafati | 8 | 16.62 | 6.50 | 6.38 | 50.98 | 6.75 | 4.75 | 47.37 | 3.38 | 5 | 67.50 | 59.55 |

### Reggiana scorers

Jaylen Barford led the team with 16.00 points per game, ahead of Riccardo Visconti at 11.00. Jaime Echenique scored 7.75 of his 8.75 points per game from two-pointers and attempted no threes.

Scoring profiles of Reggiana players ([`06_avg_sc_team_players.png`](plots_sc_reb_stocks/06_avg_sc_team_players.png)); Reggiana player scoring ([`06_avg_sc_team.csv`](tables_sc_reb_stocks/06_avg_sc_team.csv)).

![Scoring profiles of Reggiana players](plots_sc_reb_stocks/06_avg_sc_team_players.png)

| Player | GP | AVG PTS | AVG P2S | AVG P2A | P2% | AVG P3S | AVG P3A | P3% | AVG FTS | AVG FTA | FT% | eFG% |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Jaylen Barford | 9 | 16 | 8.22 | 8.78 | 46.84 | 5.33 | 6.89 | 25.81 | 2.44 | 3.22 | 75.86 | 43.26 |
| Riccardo Visconti | 9 | 11 | 3.33 | 2.78 | 60 | 5 | 4.89 | 34.09 | 2.67 | 2.78 | 96 | 54.35 |
| Jaime Echenique | 8 | 8.75 | 7.75 | 5.75 | 67.39 | 0 | 0 | 0 | 1 | 2.38 | 42.11 | 67.39 |
| Luca Severini | 9 | 8.33 | 1.78 | 1.33 | 66.67 | 5.67 | 4.56 | 41.46 | 0.89 | 1.22 | 72.73 | 63.21 |
| Rob Edwards | 8 | 8 | 3.50 | 4.50 | 38.89 | 2.62 | 3 | 29.17 | 1.88 | 2.38 | 78.95 | 40.83 |
| Derek Ogbeide | 8 | 7.25 | 5.25 | 4.12 | 63.64 | 0 | 0 | 0 | 2 | 3.25 | 61.54 | 63.64 |
| Speedy Smith | 5 | 7 | 1.60 | 1.60 | 50 | 2.40 | 3.40 | 23.53 | 3 | 4 | 75 | 40 |
| JT Thor | 9 | 6.33 | 4 | 4.11 | 48.65 | 1.67 | 2.89 | 19.23 | 0.67 | 1.33 | 50 | 40.48 |
| Lorenzo Uglietti | 9 | 5.89 | 2.89 | 2.78 | 52 | 2 | 1.22 | 54.55 | 1 | 1.78 | 56.25 | 61.11 |
| Tomas Woldetensae | 5 | 2.80 | 1.60 | 1.20 | 66.67 | 1.20 | 2.80 | 14.29 | 0 | 0.40 | 0 | 35 |

## Rebounding Composition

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
