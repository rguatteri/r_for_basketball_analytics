# Scoring, Rebounding, and Assist Inequality

This analysis uses `BasketballAnalyzeR::inequality()` to measure how concentrated points, rebounds, and assists are among a team’s leading contributors. Lorenz curves show the cumulative shares; Gini coefficients summarise the concentration for team comparisons.

## Contents

| File/Directory | Purpose |
|---|---|
| [`05_inequality.R`](05_inequality.R) | R script containing the complete analysis |
| [`plots_inequality/`](plots_inequality/) | 7 result PNG figures |
| [`tables_inequality/`](tables_inequality/) | 12 CSV result tables |

## Dependencies and Input Data

[`05_inequality.R`](05_inequality.R) requires `BasketballAnalyzeR`, `dplyr`, `cowplot`, `ggnetwork`, and `ggplotify`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), and [`pbox_lba.csv`](../00_data/pbox_lba.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Compare like-sized groups within each statistic:** Take the eight highest contributors on each team for points and rebounds, and the five highest for assists. Read the Lorenz curves from the lowest to the highest contributor among the selected players.
- **Compare team totals and efficiency:** Plot each Gini index against the corresponding team total. Colour the scoring, rebounding, and assist plots by offensive effective field-goal percentage, offensive rebounding percentage, and offensive turnover ratio, respectively.
- **Inspect the extremes:** Rank teams by Gini index, compare Reggiana with its opponent groups, and show cumulative player contributions for the lowest- and highest-inequality teams in each category.

<details>
<summary>Original script comments, by workflow step</summary>

<details>
<summary>Introduction (lines 1–7)</summary>

[View in the R script](05_inequality.R#L1-L7). The excerpts omit executable lines.

```text
# This script leverages the BasketballAnalyzeR::inequality() function to conduct
# an inequality analysis on all teams competing in the 2026/2027 Lega Basket
# Serie A (LBA) regular season.

# The BasketballAnalyzeR::inequality() function quantifies inequality by
# computing the Gini coefficient, and graphically represents it by means of the
# Lorenz curve.
```

</details>

<details>
<summary>Theoretical Introduction (lines 10–65)</summary>

[View in the R script](05_inequality.R#L10-L65). The excerpts omit executable lines.

```text
# Theoretical Introduction #####################################################

# Inequality (a concept originally born in economics) is the extent to which a
# small fraction of the population tends to own a big share of the total wealth.
# The extremes are represented by equal distribution (i.e., everybody has the
# same "quantity") or maximal inequality.

# Generally speaking, in Statistics, inequality is related to the extent to
# which a big share of the analyzed variable tends to be concentrated in a small
# fraction of the cases.

# In basketball, inequality can be used to measure the dependence of the team
# on a small number of players with respect to a given game variable.

# For instance, inequality of points made occurs when there are few players who
# score a big part of the total points of the team.
# Within this frame, maximal inequality means that all the points are scored by
# just one player.
# Conversely, equal distribution occurs when all team members score the same
# number of points.
# The same concept can be extended to any other game variable.

# To measure and graphically represent how far a situation is from a totally
# equal distribution, the Gini coefficient and the Lorenz curve are used.
# The Gini coefficient is an index ranging from 0 (equal distribution) to 100%
# (maximal inequality).
# Its mathematical definition is based on the Lorenz curve, which plots the
# fraction y of the total variable (e.g., the points scored) on the y-axis that
# is cumulatively referred to the bottom fraction x of the population.
# In other words, the Lorenz curve shows what percentage of selected players’
# points was scored by the lowest-scoring x% of those players.
# Two lines are usually added to the graph, representing the two distributions
# with perfect equality and maximal inequality, respectively.
# The area that lies between the line of equality and the Lorenz curve
# represents the so-called inequality area; the larger its size, the higher the
# inequality.
# The Gini coefficient can then be obtained as the ratio of the inequality area
# to the total area between the line of equality and that of inequality.

# To hopefully clarify the meaning of these tools, consider the example below.
# Consider the first 8 players of Pallacanestro Reggiana for points scored
# (in increasing order) during the 2026/2027 LBA regular season.

# Cumulative players' count
# Cumulative scored points' count
# Percentage over total players
# Percentage over total points

# When taking into account the table created by the code above, the Lorenz curve
# is obtained by joining the points with coordinates given by 'CPL%' (x-axis)
# and 'CPTS%' (y-axis).
```

</details>

<details>
<summary>Analytical Recommendations (lines 70–77)</summary>

[View in the R script](05_inequality.R#L70-L77). The excerpts omit executable lines.

```text
# Analytical Recommendations ###################################################

# It is recommended to include at most 8-9 players in the analysis, so as to
# consider just the fundamental lineups.
# Indeed including players who don't play much inflates inequality without a
# specific interpretative advantage.
# Similarly, comparisons among teams have to be made considering the same number
# of players for all teams.
```

</details>

<details>
<summary>Setup (lines 80–161)</summary>

[View in the R script](05_inequality.R#L80-L161). The excerpts omit executable lines.

```text
# Setup ########################################################################

# (Install and) load the required packages
#install.packages("ggnetwork")
#install.packages("ggplotify")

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

# Compute statistics for all teams

# Initialize an empty list to store Lorenz curves' arrangements

# Initialize an empty list to store scatter plots

# Initialize an empty list to store tables

# Define a custom palette to color-code team labels based on values of selected
# Four Factors

# Output: Lorenz curves' arrangements (replace these paths with real ones)

# Output: scatter plots (replace these paths with real ones)

# Output: correlation matrix (replace these paths with real ones)

# Output: tables (replace these paths with real ones)

# Optional cleanup
```

</details>

<details>
<summary>1. SCORING INEQUALITY (lines 165–249)</summary>

[View in the R script](05_inequality.R#L165-L249). The excerpts omit executable lines.

```text
# 1. SCORING INEQUALITY ########################################################

# Define a function to investigate the inequality of selected statistics for a
# selected number of players of each LBA team

  # Store LBA team names in a distinct character vector

  # Initialize an empty vector to store Gini coefficients

  # Initialize an empty list to store inequality plots

    # 'ineq' is an R object of class 'inequality'
    # 'ineq$Gini' and 'ineq$Lorenz'  contain (in the form of a list) the Gini
    # coefficient value and the cumulative distribution used to plot the Lorenz
    # curve, respectively

# For each LBA team, investigate the inequality of points scored by the 8 best
# scorers (i.e., scoring the most points overall) over the first nine rounds of
# the 2026/2027 LBA regular season.

# Arrange Lorenz curves for all teams in a 4 × 4 grid

# Store LBA team names, the respective Gini coefficients, and their ranking in a
# data frame

# Milano is the team with the lowest scoring inequality (Gini Index ≈ 14.1%),
# and the only team with Gini Index < 15% along with BC Roma (which in turn is,
# as a side note, the team averaging the most points scored and conceded per
# game).
# Treviso is the team with the highest scoring inequality (Gini Index ≈ 34.5%),
# and the only team with Gini Index > 30% along with Trento (Gini Index ≈ 31.8%).
# Pallacanestro Reggiana is 10th in terms of scoring inequality league-wide
# (Gini Index ≈ 20.8%).

# An interesting further analysis can be carried out by jointly considering the
# Gini coefficients and the total points scored by the teams, along with the
# respective Offensive Effective Field Goal Percentage (eFG% Off)

# Create a scatter plot of the Gini coefficient (x-axis) against the points
# scored by a team (y-axis), and color-code team labels based on the respective
# eFG% values

# N.B. Average points per game are more commonly taken into account than total
# points scored, nevertheless I decided to plot the latter (which I used to
# compute scoring inequality in the first place).
# As a side note, the resulting scatter plot is visually identical regardless of
# using total points scored or average points per game.

# Generally speaking, it seems that teams with higher scoring inequality record
# lower eFG%, and vice versa.
# However, please note this is just a general tendency.
# As a counter example, Varese and Trieste show the 4th- and 5th-highest scoring
# inequality, respectively (Gini Index ≈ 27.8% and ≈ 28%, respectively), yet
# they record the 4th- and 5th-highest eFG%, respectively (eFG% ≈ 54.8% and ≈
# 54.2%, respectively).
# Plus, Venezia shows the 4th-lowest scoring inequality (Gini Index ≈ 16.6%),
# yet it records the 5th-lowest eFG% (51.5%).
```

</details>

<details>
<summary>1.1 FOCUS ON A SELECTED TEAM (lines 252–275)</summary>

[View in the R script](05_inequality.R#L252-L275). The excerpts omit executable lines.

```text
# 1.1 FOCUS ON A SELECTED TEAM  ################################################

# Define a function to store average Gini coefficients for the team of interest,
# the teams it already faced, and those yet to face in three distinct vectors

# Create a data frame storing average Gini coefficients of scoring inequality

# The scoring inequality of Pallacanestro Reggiana is lower than the average of
# the teams it faced so far in the season (Gini Index 23.6%), but higher than
# that of the teams it yet has to face (Gini Index ≈ 19.2%).
```

</details>

<details>
<summary>1.2 HOW DO AVERAGE POINTS PER GAME VARY WITH SCORING INEQUALITY? (lines 278–302)</summary>

[View in the R script](05_inequality.R#L278-L302). The excerpts omit executable lines.

```text
# 1.2 HOW DO AVERAGE POINTS PER GAME VARY WITH SCORING INEQUALITY? #############

# Store the names of teams whose Gini coefficient is lower than or equal to 20%
# in a character vector

# Compute the average points scored per game for teams whose Gini coefficient is
# (not) lower than or equal to 20%

# Average PPG ≈ 91.83

# Average PPG ≈ 85.82

# These findings seem to suggest that, on average, teams with lower inequality
# tend to score more points per game.
# Again, this is just a general tendency.
```

</details>

<details>
<summary>1.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST SCORING INEQUALITY (lines 305–353)</summary>

[View in the R script](05_inequality.R#L305-L353). The excerpts omit executable lines.

```text
# 1.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST SCORING INEQUALITY ############

# Define a function to investigate the cumulative composition of selected
# statistics for a given team

# Milano's Gini coefficient is ≈ 14.1%, the lowest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.

# When taking into account only the 8 best players by total points scored, ≈ 48%
# of Milano's total points scored by its eight best scorers (627) were scored
# by four players (namely R.J. Cole with 108, Moses Wright with 106, Jason
# Burnell with 85, and Ousmane Diop with 73).

# Treviso's Gini coefficient is ≈ 34.5%, the highest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.

# Most notably, when taking into account only the 8 best players by total points
# scored, ≈ 43% of Treviso's total points scored by its eight best scorers (771)
# were scored by just two players (namely DeWayne Russel with 170, and JP Macura
# with 164).
# By also including Alessandro Cappelletti (with 129 points scored), only these
# three players scored ≈ 60%!!!

# Of course this has to be interpreted just as a general tendency, not as a
# rule.
# Indeed the two teams with the lowest and highest Gini coefficient (Milano
# and Treviso, respectively) scored almost the same number of
# points (799 and 817, respectively, averaging ≈ 88.8 and 90.8 points per game,
# respectively).
# However, the team with the second highest Gini coefficient (i.e., Trento)
# scored (much) less points than Milano (738, averaging 82 points per game).

# Optional cleanup
```

</details>

<details>
<summary>2. REBOUNDING INEQUALITY (lines 357–416)</summary>

[View in the R script](05_inequality.R#L357-L416). The excerpts omit executable lines.

```text
# 2. REBOUNDING INEQUALITY #####################################################

# Compute the number of total rebounds grabbed by each player and team

# For each LBA team, investigate the inequality of rebounds grabbed by the 8
# best rebounders (i.e., grabbing the most rebounds overall) over the first nine
# rounds of the 2026/2027 LBA regular season.

# Pallacanestro Reggiana (Reggio Emilia) is the team with the lowest rebounding
# inequality (Gini Index ≈ 16.2%), and one out of the four LBA teams with Gini
# Index < 20% (the other three being Milano, BC Roma, and Trento, with Gini
# Index ≈ 16.9%, ≈ 17.3%, and ≈ 19.5%, respectively).
# Verona is (by far) the team with the highest rebounding inequality (Gini Index
# ≈ 37.2%), and the only team with Gini Index > 30% along with Scafati (Gini
# Index ≈ 30.6%).
# These two teams, along with Trieste (Gini Index ≈ 28.1%) are the only three
# LBA teams with rebounding inequality > 25%.

# Jointly consider Gini coefficients and total rebounds grabbed, along with the
# Offensive Rebounding Percentage (REB% Off) of each team

# Create a scatter plot of the Gini coefficient (x-axis) against the rebounds
# grabbed by a team (y-axis), and color-code team labels based on the respective
# REB% Off values

# Verona ([by far] the team with the highest rebounding inequality) is also (by
# far) the team with the highest REB% Off (≈ 40.7%), and the only LBA team with
# REB% > 40%.
# Generally speaking, it seems that teams with higher rebounding inequality grab
# less rebounds (and vice versa), similar to what observed for scoring inequality
# and eFG%.
# However, this "correlation" looks less evident than that between scoring
# inequality and eFG%.
# However, please note this is just a general tendency.
```

</details>

<details>
<summary>2.1 FOCUS ON A SELECTED TEAM (lines 419–429)</summary>

[View in the R script](05_inequality.R#L419-L429). The excerpts omit executable lines.

```text
# 2.1 FOCUS ON A SELECTED TEAM #################################################

# The rebounding inequality of Pallacanestro Reggiana is lower than both the
# average of the teams it faced so far in the season (Gini Index ≈ 24.5%) and
# that of the teams it yet has to face (Gini Index ≈ 21.7%).
```

</details>

<details>
<summary>2.2 HOW DO AVERAGE REBOUNDS PER GAME VARY WITH REBOUNDING INEQUALITY? (lines 432–457)</summary>

[View in the R script](05_inequality.R#L432-L457). The excerpts omit executable lines.

```text
# 2.2 HOW DO AVERAGE REBOUNDS PER GAME VARY WITH REBOUNDING INEQUALITY? ########

# Store the names of teams whose Gini coefficient is lower than or equal to 20%
# in a character vector

# Compute the average rebounds per game for teams whose Gini coefficient is
# (not) lower than or equal to 20%

# Average RPG ≈ 37.33

# Average RPG ≈ 36.88

# It seems that teams with lower inequality tend to average slightly more
# rebounds per game.
# However, it is worth noting that only four LBA teams have rebounding
# inequality values lower than 20%, making this assumption not robust.
```

</details>

<details>
<summary>2.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST REBOUNDING INEQUALITY (lines 460–484)</summary>

[View in the R script](05_inequality.R#L460-L484). The excerpts omit executable lines.

```text
# 2.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST REBOUNDING INEQUALITY #########

# Reggio Emilia (≈ 16%) and Verona (≈ 37%) have the lowest and highest values of
# the Gini coefficient among all LBA teams, respectively.
# Let's investigate the cumulative rebounding composition of these teams.

# When taking into account only the 8 best players by total rebounds, ≈ 47%
# of Reggio Emilia's total rebounds grabbed by its eight best rebounders (250)
# were grabbed by four players (namely Derek Ogbeide with 47, JT Thor with 36,
# Luca Severini with 34, and Jaylen Barford with 33).

# When taking into account only the 8 best players by total rebounds, Mike Tobey
# and Andrea Loro grabbed almost half (≈ 47%) of Verona's total rebounds!
# Mike Tobey alone grabbed ≈ 31%!!
# When taking into account RJ Melendez as well, these 3 players grabbed ≈ 62% of
# Verona's total rebounds (301).
# Specifically, Mike Tobey grabbed 94 rebounds, Andrea Loro 48, and RJ Melendez
# 46.

# Optional cleanup
```

</details>

<details>
<summary>3. ASSIST INEQUALITY (lines 488–541)</summary>

[View in the R script](05_inequality.R#L488-L541). The excerpts omit executable lines.

```text
# 3. ASSIST INEQUALITY  ########################################################

# For each LBA team, investigate the inequality of assists recorded by the 5
# best assist-men (i.e., recording the most assists overall) for the first seven
# rounds of the 2026/2027 LBA regular season.
# For each team, five players are taken into account (instead of eight, as done
# with points and rebounds) because assists are sparser than points and/or
# rebounds.

# Milano is the team with the lowest assist inequality (Gini Index = 14.8%), the
# only team with Gini Index < 15%, and one out of the two LBA teams with assist
# inequality lower than 20% (the other being Venezia, with Gini Index = 18%).
# Treviso is the team with the highest assist inequality (Gini Index ≈ 49.6%).
# Besides Treviso, four other teams have assist inequality > 40% (Trieste,
# BC Roma, Scafati, and Trento, with Gini Index ≈ 45.6%, ≈ 42%, ≈ 41.5%, and
# ≈ 40.9%, respectively).
# Pallacanestro Reggiana is 3rd in terms of scoring inequality league-wide
# (Gini Index ≈ 22.2%).

# Jointly consider Gini coefficients and total assists recorded, along with the
# Offensive Turnovers Per Possession (TO Ratio Off) of each team

# Create a scatter plot of the Gini coefficient (x-axis) against the assists
# recorded by a team (y-axis), and color-code team labels based on the
# respective TO Ratio Off values

# Generally speaking, it seems that teams with higher assist inequality record
# lower TO Ratio values, and vice versa.
# However, please note this is just a general tendency.
# As a counter example, Scafati and Trento show the 4th- and 5th-highest assist
# inequality, respectively (Gini Index ≈ 41.5% and ≈ 40.9%, respectively), yet
# they record the 3rd-highest and the highest TO Ratio values, respectively (TO
# Ratio = 19 and ≈ 21.7%, respectively).
```

</details>

<details>
<summary>3.1 FOCUS ON A SELECTED TEAM (lines 544–554)</summary>

[View in the R script](05_inequality.R#L544-L554). The excerpts omit executable lines.

```text
# 3.1 FOCUS ON A SELECTED TEAM #################################################

# The assist inequality of Pallacanestro Reggiana is lower than both the
# average of the teams it faced so far in the season (Gini Index = 33.9%) and
# that of the teams it yet has to face (Gini Index ≈ 34.9%).
```

</details>

<details>
<summary>3.2 HOW DO AVERAGE ASSISTS PER GAME VARY WITH ASSIST INEQUALITY? (lines 557–584)</summary>

[View in the R script](05_inequality.R#L557-L584). The excerpts omit executable lines.

```text
# 3.2 HOW DO AVERAGE ASSISTS PER GAME VARY WITH ASSIST INEQUALITY? #############

# Store the names of teams whose Gini coefficient is lower than or equal to 30%
# in a character vector.
# A value of 30% is used as a threshold (instead of 20%, as done with points and
# rebounds) because, given that assists are sparser than points and/or rebounds,
# Gini coefficient values are generally higher for the former than the latter.

# Compute the average assists per game for teams whose Gini coefficient is
# (not) lower than or equal to 30%

# Average APG ≈ 17.91

# Average APG ≈ 18.58

# It seems that teams with lower inequality tend to average slightly more
# assists per game.
# Again, this is a general tendency.
```

</details>

<details>
<summary>3.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST ASSIST INEQUALITY (lines 587–607)</summary>

[View in the R script](05_inequality.R#L587-L607). The excerpts omit executable lines.

```text
# 3.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST ASSIST INEQUALITY #############

# Milano (≈ 15%) has the lowest value of the Gini coefficient among all LBA
# teams, while Treviso has the highest (≈ 50%).
# Let's investigate the cumulative assist composition of these teams.

# When taking into account only the 5 best players by total assists, three
# players accounted for ≈ 72% of Milano's 125 assists (namely Darius Thompson
# and Devon Hall with 30 each, and RJ Cole with 29).

# When taking into account only the 5 best players by total assists, Darius
# Brown alone accounted for ≈ 43% (i.e., 55) of Trento's 127 assists!
# When taking into account Quincy Olivari as well (26 assists), these two
# players accounted for ≈ 64%!!

# Optional cleanup
```

</details>

<details>
<summary>4. CORRELATION (lines 612–654)</summary>

[View in the R script](05_inequality.R#L612-L654). The excerpts omit executable lines.

```text
# 4. CORRELATION ###############################################################

# Investigate pairwise linear correlation between selected numerical variables.
# An in-depth explanation of correlation is available in 06_pattern.R

# Compute pairwise linear correlation between the selected numerical variables.
# The 'threshold' argument sets the correlation cutoff.
# The 'sig.level' argument sets the significance level (default: 0.95).

# Plot a graphical representation of the correlation matrix.
# This requires ggnetwork, a package used to plot network objects with ggplot2,
# and ggplotify, which converts a plot to a 'grob' or a 'ggplot' object so that
# it joins the 'grid' and 'ggplot2' ecosystem.

# Plot the correlation matrix only

# There seems to be a strong positive correlation (0.54) between scoring
# inequality (SI) and assist inequality (AI).
# Strong positive correlations also exist between total points scored and
# assists (0.86) and eFG% Off and assists (0.89).
# As expected, there are strong positive correlations between total points
# scored and eFG% Off (0.86) and total rebounds and REB% Off (0.56), as well as
# a strong negative correlation between total points scored and TO Ratio Off
# (–0.59).
```

</details>

<details>
<summary>SAVE VISUALIZATIONS AS PNGs, AND TABLES AS CSVs (lines 657–683)</summary>

[View in the R script](05_inequality.R#L657-L683). The excerpts omit executable lines.

```text
# SAVE VISUALIZATIONS AS PNGs, AND TABLES AS CSVs ##############################

# Save Lorenz curves' arrangements as PNGs

# Save scatter plots as PNGs

# Save the correlation matrix as PNG

# Save tables as CSVs

# Optional cleanup
```

</details>

</details>

<a name="how-to-run"></a>

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> In a fresh R session, start at the `Setup` heading. The earlier Lorenz-curve example is optional and references `pbox_lba` and `team_analyzed` before the script defines them. To run it separately after setup, draw its base-R `plot()` and `lines()` as separate calls. The original assist-section comment says “first seven rounds”, but the analysis reads the nine-round CSVs without a round filter. The `10_ineq_ast_focus.csv` column headed `AVG Rebounding Inequality (%)` contains assist inequality; the source header is reproduced as supplied.

<a name="results-and-interpretation"></a>

# Results

## Scoring Inequality

Among each club’s eight leading scorers, Milano had the lowest Gini index (14.1%) and Treviso the highest (34.5%). Reggiana ranked tenth at 20.83%, below the average for teams already faced (23.60%) but above the average for those still to face (19.17%). A lower index means that scoring was shared more evenly, not that a team scored more.

Scoring Lorenz curves for all 16 teams ([`01_ineq_lorenz_pts.png`](plots_inequality/01_ineq_lorenz_pts.png)); League scoring Gini indices and rankings ([`01_ineq_pts.csv`](tables_inequality/01_ineq_pts.csv)).

![Scoring Lorenz curves for all 16 teams](plots_inequality/01_ineq_lorenz_pts.png)

| Team | Gini Index (%) | Scoring Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 14.94 | 2 |
| Bologna | 17.86 | 6 |
| Cantù | 20.40 | 8 |
| Maxima Roma | 20.46 | 9 |
| Milano | 14.06 | 1 |
| Napoli | 16.32 | 3 |
| Reggio Emilia | 20.83 | 10 |
| Scafati | 22.94 | 11 |
| Tortona | 16.80 | 5 |
| Trento | 31.75 | 15 |
| Treviso | 34.45 | 16 |
| Trieste | 28.04 | 14 |
| Udine | 24.77 | 12 |
| Varese | 27.78 | 13 |
| Venezia | 16.57 | 4 |
| Verona | 20.33 | 7 |

Scoring inequality: Reggiana and opponent groups ([`02_ineq_pts_focus.csv`](tables_inequality/02_ineq_pts_focus.csv)).

| Team | AVG Scoring Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 20.83 |
| Teams Faced | 23.60 |
| Teams Yet To Face | 19.17 |

### Scoring concentration and production

Teams with a scoring Gini index of 20% or less averaged 91.83 points per game, versus 85.82 for the other teams. This was not true of every pairing: Treviso averaged more points than Milano despite relying more heavily on its leading scorers. DeWayne Russell and JP Macura supplied 334 of the 771 points scored by Treviso’s top eight.

Scoring inequality versus total points, coloured by offensive eFG% ([`02_ineq_scatter_pts.png`](plots_inequality/02_ineq_scatter_pts.png)); Player contributions on the least scoring-concentrated team ([`03_ineq_pts_min.csv`](tables_inequality/03_ineq_pts_min.csv)).

![Scoring inequality versus total points, coloured by offensive eFG%](plots_inequality/02_ineq_scatter_pts.png)

| Player | PTS | CPL | CPTS | CPL% | CPTS% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Marko Guduric | 61 | 1 | 61 | 12.50 | 9.73 |
| Giampaolo Ricci | 62 | 2 | 123 | 25 | 19.62 |
| Darius Thompson | 64 | 3 | 187 | 37.50 | 29.82 |
| Leandro Bolmaro | 68 | 4 | 255 | 50 | 40.67 |
| Ousmane Diop | 73 | 5 | 328 | 62.50 | 52.31 |
| Jason Burnell | 85 | 6 | 413 | 75 | 65.87 |
| Moses Wright | 106 | 7 | 519 | 87.50 | 82.78 |
| R.J. Cole | 108 | 8 | 627 | 100 | 100 |

Player contributions on the most scoring-concentrated team ([`04_ineq_pts_max.csv`](tables_inequality/04_ineq_pts_max.csv)).

| Player | PTS | CPL | CPTS | CPL% | CPTS% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matteo Chillo | 24 | 1 | 24 | 12.50 | 3.11 |
| Federico Miaschi | 34 | 2 | 58 | 25 | 7.52 |
| Valentine Chery | 73 | 3 | 131 | 37.50 | 16.99 |
| Ike Anigbogu | 79 | 4 | 210 | 50 | 27.24 |
| Brekkott Chapman | 98 | 5 | 308 | 62.50 | 39.95 |
| Alessandro Cappelletti | 129 | 6 | 437 | 75 | 56.68 |
| JP Macura | 164 | 7 | 601 | 87.50 | 77.95 |
| DeWayne Russell | 170 | 8 | 771 | 100 | 100 |

## Rebounding Inequality

Reggiana’s top eight rebounders shared the work more evenly than those of any other team (16.23%). Verona was at the opposite extreme (37.16%). Reggiana also fell below both opponent-group averages, 24.49% and 21.72%.

Rebounding Lorenz curves for all 16 teams ([`03_ineq_lorenz_reb.png`](plots_inequality/03_ineq_lorenz_reb.png)); League rebounding Gini indices and rankings ([`05_ineq_reb.csv`](tables_inequality/05_ineq_reb.csv)).

![Rebounding Lorenz curves for all 16 teams](plots_inequality/03_ineq_lorenz_reb.png)

| Team | Gini Index (%) | Rebounding Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 17.31 | 3 |
| Bologna | 20.09 | 5 |
| Cantù | 21.13 | 7 |
| Maxima Roma | 22.65 | 10 |
| Milano | 16.88 | 2 |
| Napoli | 22.59 | 9 |
| Reggio Emilia | 16.23 | 1 |
| Scafati | 30.56 | 15 |
| Tortona | 24.26 | 12 |
| Trento | 19.53 | 4 |
| Treviso | 24.75 | 13 |
| Trieste | 28.11 | 14 |
| Udine | 22.85 | 11 |
| Varese | 22 | 8 |
| Venezia | 20.87 | 6 |
| Verona | 37.16 | 16 |

Rebounding inequality: Reggiana and opponent groups ([`06_ineq_reb_focus.csv`](tables_inequality/06_ineq_reb_focus.csv)).

| Team | AVG Rebounding Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 16.23 |
| Teams Faced | 24.49 |
| Teams Yet To Face | 21.72 |

### Rebounding concentration and production

Verona’s concentration is visible in the player totals: Mike Tobey grabbed 94 of the 301 rebounds credited to its top eight. Reggiana’s leading rebounder, Derek Ogbeide, accounted for 47 of its top eight’s 250. The lower- and higher-inequality groups nevertheless averaged similar overall rebound totals: 37.33 and 36.88 per game, respectively.

Rebounding inequality versus total rebounds, coloured by offensive rebounding percentage ([`04_ineq_scatter_reb.png`](plots_inequality/04_ineq_scatter_reb.png)); Player contributions on the least rebounding-concentrated team ([`07_ineq_reb_min.csv`](tables_inequality/07_ineq_reb_min.csv)).

![Rebounding inequality versus total rebounds, coloured by offensive rebounding percentage](plots_inequality/04_ineq_scatter_reb.png)

| Player | REB | CPL | CREB | CPL% | CREB% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Riccardo Visconti | 19 | 1 | 19 | 12.50 | 7.60 |
| Rob Edwards | 22 | 2 | 41 | 25 | 16.40 |
| Lorenzo Uglietti | 29 | 3 | 70 | 37.50 | 28 |
| Jaime Echenique | 30 | 4 | 100 | 50 | 40 |
| Jaylen Barford | 33 | 5 | 133 | 62.50 | 53.20 |
| Luca Severini | 34 | 6 | 167 | 75 | 66.80 |
| JT Thor | 36 | 7 | 203 | 87.50 | 81.20 |
| Derek Ogbeide | 47 | 8 | 250 | 100 | 100 |

Player contributions on the most rebounding-concentrated team ([`08_ineq_reb_max.csv`](tables_inequality/08_ineq_reb_max.csv)).

| Player | REB | CPL | CREB | CPL% | CREB% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Lorenzo Ambrosin | 16 | 1 | 16 | 12.50 | 5.32 |
| Federico Zampini | 17 | 2 | 33 | 25 | 10.96 |
| Federico Poser | 22 | 3 | 55 | 37.50 | 18.27 |
| Andrew Andrews | 24 | 4 | 79 | 50 | 26.25 |
| Jermaine Samuels | 34 | 5 | 113 | 62.50 | 37.54 |
| RJ Melendez | 46 | 6 | 159 | 75 | 52.82 |
| Andrea Loro | 48 | 7 | 207 | 87.50 | 68.77 |
| Mike Tobey | 94 | 8 | 301 | 100 | 100 |

## Assist Inequality

Assists are compared among five contributors per team rather than eight. Milano had the most even distribution (14.80%) and Treviso the least even (49.64%); Reggiana ranked third-lowest at 22.17%. The focus CSV retains a rebounding header, but its values are assist Gini indices.

Assist Lorenz curves for all 16 teams ([`05_ineq_lorenz_ast.png`](plots_inequality/05_ineq_lorenz_ast.png)); League assist Gini indices and rankings ([`09_ineq_ast.csv`](tables_inequality/09_ineq_ast.csv)).

![Assist Lorenz curves for all 16 teams](plots_inequality/05_ineq_lorenz_ast.png)

| Team | Gini Index (%) | Assist Inequality Ranking |
| --- | ---: | ---: |
| BC Roma | 42.04 | 14 |
| Bologna | 36.29 | 9 |
| Cantù | 22.97 | 4 |
| Maxima Roma | 39.72 | 11 |
| Milano | 14.80 | 1 |
| Napoli | 32.65 | 7 |
| Reggio Emilia | 22.17 | 3 |
| Scafati | 41.53 | 13 |
| Tortona | 38.18 | 10 |
| Trento | 40.94 | 12 |
| Treviso | 49.64 | 16 |
| Trieste | 45.64 | 15 |
| Udine | 35.20 | 8 |
| Varese | 28.24 | 5 |
| Venezia | 18 | 2 |
| Verona | 28.85 | 6 |

Assist inequality: Reggiana and opponent groups ([`10_ineq_ast_focus.csv`](tables_inequality/10_ineq_ast_focus.csv)).

| Team | AVG Rebounding Inequality (%) |
| --- | ---: |
| Pallacanestro Reggiana | 22.17 |
| Teams Faced | 33.90 |
| Teams Yet To Face | 34.93 |

### Assist concentration and production

Teams with an assist Gini index of 30% or less averaged 17.91 assists per game, compared with 18.58 above the cutoff. The two player tables describe Milano and **Trento**: despite the `max` filename, the script exports Trento here, not league-high Treviso. Darius Brown supplied 55 of the 127 assists credited to Trento’s top five.

Assist inequality versus total assists, coloured by offensive turnover ratio ([`06_ineq_scatter_ast.png`](plots_inequality/06_ineq_scatter_ast.png)); Player contributions on the least assist-concentrated team ([`11_ineq_ast_min.csv`](tables_inequality/11_ineq_ast_min.csv)).

![Assist inequality versus total assists, coloured by offensive turnover ratio](plots_inequality/06_ineq_scatter_ast.png)

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Leandro Bolmaro | 17 | 1 | 17 | 20 | 13.60 |
| Marko Guduric | 19 | 2 | 36 | 40 | 28.80 |
| R.J. Cole | 29 | 3 | 65 | 60 | 52 |
| Darius Thompson | 30 | 4 | 95 | 80 | 76 |
| Devon Hall | 30 | 5 | 125 | 100 | 100 |

Trento player contributions (exported comparison) ([`12_ineq_ast_max.csv`](tables_inequality/12_ineq_ast_max.csv)).

| Player | AST | CPL | CAST | CPL% | CAST% |
| --- | ---: | ---: | ---: | ---: | ---: |
| Isaiah Bigelow | 10 | 1 | 10 | 20 | 7.87 |
| Toto Forray | 12 | 2 | 22 | 40 | 17.32 |
| Charles Brown | 24 | 3 | 46 | 60 | 36.22 |
| Quincy Olivari | 26 | 4 | 72 | 80 | 56.69 |
| Darius Brown | 55 | 5 | 127 | 100 | 100 |

## Correlations Across Teams

Scoring inequality and assist inequality were positively correlated across the 16 teams (r = 0.54). Total assists also tracked total points (r = 0.86) and offensive eFG% (r = 0.89). These correlations describe the nine-round sample; they do not show that concentrating or distributing contributions causes higher production.

Correlation matrix for selected inequality and performance measures ([`07_ineq_corr_matrix.png`](plots_inequality/07_ineq_corr_matrix.png)).

![Correlation matrix for selected inequality and performance measures](plots_inequality/07_ineq_corr_matrix.png)
