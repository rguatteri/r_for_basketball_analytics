# Patterns in Player and Team Statistics

This analysis uses `BasketballAnalyzeR::corranalysis()` and `BasketballAnalyzeR::MDSmap()` to examine relationships between box-score measures and similarities between players or teams. It highlights Reggiana in the similarity maps.

## Contents

| File/Directory | Purpose |
|---|---|
| [`06_patterns.R`](06_patterns.R) | R script containing the complete analysis |
| [`plots_patterns/`](plots_patterns/) | 11 result PNG figures |

## Dependencies and Input Data

[`06_patterns.R`](06_patterns.R) requires `BasketballAnalyzeR`, `dplyr`, `ggnetwork`, `ggplotify`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tbox_lba.csv), [`obox_lba.csv`](../00_data/obox_lba.csv), [`tbox_lba_full.csv`](../00_data/tbox_lba_full.csv), [`pbox_lba.csv`](../00_data/pbox_lba.csv), and [`pbox_lba_full.csv`](../00_data/pbox_lba_full.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Player relationships:** Keep players with at least 120 recorded minutes and compute ten per-game statistics. Use Pearson correlations and a scatterplot matrix to examine the relationships; the scatterplot matrix uses a simplified top-eight classification.
- **Team relationships:** Combine the team-level per-game measures with pace, ratings, and both sets of Four Factors. The correlation workflow uses a threshold of 0.50 for the truncated correlation output.
- **Similarity maps:** Use nonmetric multidimensional scaling (MDS) to place similar player or team profiles near one another in two dimensions. Recolour the same maps one statistic at a time to see which measures help explain the positions.

<details>
<summary>Original script comments, by workflow step</summary>

<details>
<summary>Introduction (lines 1–4)</summary>

[View in the R script](06_patterns.R#L1-L4). The excerpts omit executable lines.

```text
# This script leverages selected BasketballAnalyzeR functions – e.g.,
# corranalysis(), MDSmap() – to reveal patterns in data covering all games
# played during the first nine rounds of the 2026/2027 Lega Basket Serie A (LBA)
# regular season.
```

</details>

<details>
<summary>Setup (lines 7–54)</summary>

[View in the R script](06_patterns.R#L7-L54). The excerpts omit executable lines.

```text
# Setup ########################################################################

# (Install and) load the required packages
#install.packages("ggnetwork")
#install.packages("ggplotify")

# Load the required data sets (replace these paths with real ones)

# Initialize an empty list to store all plots

# Initialize distinct empty object to store all player-level and team-level MDS
# plots

# Define a character vector storing the name of the team of interest

# Define distinct character vectors storing the titles of player-level and
# team-level MDS plots

# Define a custom palette to color code players based on per-game values of
# selected statistics in MDS plots

# Output: plots (replace these paths with real ones).
```

</details>

<details>
<summary>Introduction: Correlation (lines 69–99)</summary>

[View in the R script](06_patterns.R#L69-L99). The excerpts omit executable lines.

```text
# Introduction: Correlation ####################################################

# Correlation is a linear relationship between two numerical variables.
# Specifically, correlation analysis is based on concordance indices that are
# positive when the highest (lowest) values of one variable are associated with
# the highest (lowest) values of the other variable, and negative when, on the
# contrary, the highest (lowest) values of one variable are associated with the
# (lowest) highest values of the other variable.

# The most widely used concordance index is Pearson's correlation coefficient,
# which is designed to measure both intensity and direction of a linear
# relationship between the two variables.
# Given two (numeric) variables X and Y, the value of Pearson's correlation
# coefficient (p) ranges from –1 to 1, with the extremes representing perfect
# (negative and positive, respectively) correlation, and values near 0 denoting
# absence of linear correlation (but not necessarily absence of any kind of
# association).

# It is worth mentioning that correlation analysis measures the degree of
# association between numerical variables while preserving the information
# available in them.
# In contrast, statistical dependence or mean dependence methods degrade both
# variables (in the case of statistical dependence) or one of them (in the case
# of mean dependence) to fill the role of categorical variables.

# When investigating correlation between more than two variables, one can
# compute all Pearson's correlation coefficients between each pair of variables
# and collect them in a correlation matrix.
# This is a squared matrix whose dimension is given by the number of variables.
# It is worth mentioning that a correlation matrix is symmetric, hence only the
# upper (or lower) triangle is usually shown.
```

</details>

<details>
<summary>1. ANALYZING PAIRWISE LINEAR CORRELATION AMONG VARIABLES (lines 102–108)</summary>

[View in the R script](06_patterns.R#L102-L108). The excerpts omit executable lines.

```text
# 1. ANALYZING PAIRWISE LINEAR CORRELATION AMONG VARIABLES #####################

# Pairwise linear correlation analyzes all pairs of variables in a given set.
# Specifically, the term "pairwise" indicates that, even if more than two
# variables are jointly analyzed (...) the linear correlation coefficient
# remains a measure of bivariate association, as it evaluates direction and
# intensity of the linear relationship between all possible pairs of variables.
```

</details>

<details>
<summary>1.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS (lines 111–197)</summary>

[View in the R script](06_patterns.R#L111-L197). The excerpts omit executable lines.

```text
# 1.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS #############################

# Reconstruct the LBA power ranking (as of Round 9 of the 2026/2027 LBA regular
# season) to identify teams that are (not) virtually qualified to the playoffs
# (i.e., the first eigth ranked teams).
# This is needed to build the scatter plot matrix.

# The obtained power ranking does correctly identify the teams that are (not)
# virtually qualified to the post-season (which is its main purpose).
# That said, it is worth mentioning that many teams' positions are swappwed
# compared to the power ranking featured on the official LBA website as of Round
# 9 of the 2026/2027 LBA regular season.
# The underlying reason of this difference is that, when two (or more) teams are
# tied for the same number of wins (W) / points (P) / win percentage (`W%`),
# direct matches/fixtures are taken into account to determine which team is
# ranked first.

# Merge the pbox_lba and lba_ranking data frames

# Compute total personal fouls drawn by each players

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba_ranking (if so, all calls below return TRUE)
# TRUE
# TRUE
# TRUE
# TRUE

# Only retain players who played at least 120 minutes during the 2026/2027 LBA
# regular season so far

# Compute per-game averages of selected statistics

# Compute pairwise linear correlation between the selected numerical variables.
# The 'threshold' argument sets the correlation cutoff.
# The 'sig.level' argument sets the significance level (default: 0.95).

# Optional: quickly inspect which pairs of variables exhibit a strong
# correlation between each other.
# 'cor.mtx.trunc' is a truncated version of the correlation matrix where all
# values that are lower than the correlation threshold (here set at 0.5) are set
# to zero.

# Plot a graphical representation of the correlation matrix.
# This requires ggnetwork, a package used to plot network objects with ggplot2,
# and ggplotify, which converts a plot to a 'grob' or a 'ggplot' object so that
# it joins the 'grid' and 'ggplot2' ecosystem.

# Plot the correlation matrix only

# Optional cleanup
```

</details>

<details>
<summary>1.1.1 Interpretation Of The Correlation Matrix And Network (lines 201–241)</summary>

[View in the R script](06_patterns.R#L201-L241). The excerpts omit executable lines.

```text
# 1.1.1 Interpretation Of The Correlation Matrix And Network ###################

# The top panel provides a graphical description of the correlation matrix.
# The lower triangle of the grid lists the values of the Pearson correlation
# coefficients.
# The upper triangle displays stylized ellipses to provide a rough idea of the
# shape of the relationship corresponding to each coefficient.
# A colored blue-red scale is used and displayed on the right, where blue and
# red denote negative and positive correlation, respectively, with intensity
# proportional to the correlation strength.
# Additionally, since corranalysis() automatically performs a statistical test
# on the null hypothesis (p = 0; with significance level 1 - a = 95%), all the
# coefficients that turn out to be not significantly different from zero are
# marked with a cross.
# In other words, a cross means that the correlation coefficient between the two
# corresponding variables cannot be considered statistically different from zero
# (while others can).

# The bottom panel shows the correlation network, where the pairs of variables
# whose Pearson's correlation coefficient is significant are joined by a blue or
# red edge (depending on whether the correlation is negative or positive,
# respectively), with color intensity proportional to the absolute value of the
# correlation coefficient.

# As for per-game averages of the analyzed player-level statistics, there are
# strong positive correlations between free throws made and personal fouls drawn
# (FTM-FD, 0.87), offensive rebounds and blocks (OREB-BLK, 0.54), and assists
# and turnovers (AST-TOV, 0.6).
# Interestingly, there are also strong positive correlation between FTM and TOV
# (0.54) and TOV and FD (0.61).
# Additionally, there are moderately positive correlations between 2-pointers
# made and offensive rebounds (P2M-OREB, 0.42), P2M and FD (0.47), FTM and AST
# (0.46), offensive and defensive rebounds (OREB-DREB, 0.47), and DREB and BLK
# (0.42).
# Moderately negative correlations also exist between 3-pointers made and
# offensive rebounds (P3M-OREB, –0.37), P3M and BLK (–0.26), OREB and AST (–0.4)
# and AST and BLK (–0.35).
# However, the correlation levels between these pairs of variables is below the
# correlation threshold.
# Last, steals do not exhibit any kind of linear correlation with the other
# variables included in this analysis.
```

</details>

<details>
<summary>1.2 SCATTER PLOT MATRIX OF PLAYER-LEVEL STATISTICS (lines 244–250)</summary>

[View in the R script](06_patterns.R#L244-L250). The excerpts omit executable lines.

```text
# 1.2 SCATTER PLOT MATRIX OF PLAYER-LEVEL STATISTICS ###########################

# When scatterplot() is given three or more variables as input, it produces a
# scatter plot matrix.
# The upper triangle of this matrix shows the values of the Pearson correlation
# coefficients (also displayed separately for the groups set by the selected
# categorical variable).
```

</details>

<details>
<summary>1.2.1 Interpretation Of The Scatter Plot Matrix (lines 257–275)</summary>

[View in the R script](06_patterns.R#L257-L275). The excerpts omit executable lines.

```text
# 1.2.1 Interpretation Of The Scatter Plot Matrix ##############################

# In the resulting scatter plot matrix, the scatter plots are displayed in place
# of the stylized ellipses.
# In the scatter plots, each point is a player, color-coded based on whether his
# team qualified for the playoffs or not.
# Additionally, a categorical grouping variable can be added in order to analyze
# within-group correlations (in this case, players are discriminated based on
# whether their respective team qualified for the playoffs or not).
# Last, no significance analysis is performed.

# The last two rows and the last column display univariate analysis of the game
# variables: histograms (separately for the two variables) and boxplots

# It is worth noting that when there is a positive correlation between a pair of
# variables, this is almost always higher for players whose team qualified for
# the playoffs, and vice versa for negative correlation.
# It seems that players in the best performing teams tend to strengthen the
# positive synergies between their game variables.
```

</details>

<details>
<summary>1.3 TEAM-LEVEL PER-GAME STATISTICS (lines 278–355)</summary>

[View in the R script](06_patterns.R#L278-L355). The excerpts omit executable lines.

```text
# 1.3 TEAM-LEVEL PER-GAME STATISTICS ###########################################

# Compute total fouls drawn by each team

# Double-check for perfect identity in the content of the 'Team' column (if so,
# the call below returns TRUE)
# TRUE

# Compute Possessions, PACE, ORtg/DRtg, Four Factors for all LBA teams

# Include PACE, Ratings, and Four Factors in tbox_lba, along with total fouls
# drawn by each team

# Compute per-game averages of selected statistics

# Compute pairwise linear correlation between the selected numerical variables

# Optional: inspect which pairs of variables exhibit a strong correlation
# between each other

# Plot a graphical representation of the correlation matrix

# Plot the correlation matrix only

# Instead of listing every single pair of variables showing strong linear
# correlation between each other, I think it is more appropriate to highlight
# the most "interesting" ones.
# Strong positive correlations exist between P3M and AST (0.72), P3M and PACE
# (0.62), FTM and NRtg (0.61), AST and ORtg (0.82), AST and NRtg (0.74), and AST
# and eFG% Off (0.89).
# Strong negative correlations exist between P2M and TO Ratio Off (–0.59), FTM
# and TO Ratio Off (–0.52), FTM and REB% Def (–0.61), TOV and ORtg (–0.63), and
# FT Rate Off and REB% Def (–0.54).
# Blocks do not exhibit any kind of strong linear correlation with the analyzed
# variables.

# Among the pairs of variables exhibiting strong linear correlation between each
# other at player-level, FTM and FD (0.8) and FTM and TOV (–0.5) do at
# team-level as well.
# On the other hand, OREB and BLK, AST and TOV, and TOV and FD don't.
# Strangely, the linear correlation between FTM and TOV is positive at
# player-level, but negative at team-level.

# Optional cleanup
```

</details>

<details>
<summary>2. VISUALIZING SIMILARITIES ACROSS INDIVIDUALS (lines 360–373)</summary>

[View in the R script](06_patterns.R#L360-L373). The excerpts omit executable lines.

```text
# 2. VISUALIZING SIMILARITIES ACROSS INDIVIDUALS ###############################

# To visualize similarities across individuals, multivariate data analysis
# methods are used.
# Among them, Multidimensional Scaling (MDS) is a nonlinear dimensionality
# reduction method that plots a map visualizing the level of similarity of
# individual cases of a dataset.
# In MDS, the starting point is a dissimilarity matrix (∆); dissimilarities are
# distance-like quantities that can be obtained in several ways.
# When a distance metric is used, ∆ is a distance matrix and is usually denoted
# by D^p.
# The MDS algorithm aims to display each case in a q-dimensional space (q << p)
# such that the distance matrix D^q of the obtained configuration fits as
# closely as possible the dissimilarity matrix ∆ or the distance matrix D^p.
```

</details>

<details>
<summary>2.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS (lines 375–434)</summary>

[View in the R script](06_patterns.R#L375-L434). The excerpts omit executable lines.

```text
# 2.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS #############################

# BasketballAnalyzeR::MDSmap() is based on Kruskal's nonmetric approach, which
# is one of the many approaches proposed for MDS.
# This approach requires to minimize the so-called stress index S, a measure of
# how good is the match between the resulting matrix D^q and the input matrix ∆.
# The stress index should ideally be lower than 20%.

# Consider players who played at least 120 minutes during the 2026/2027 LBA
# regular season, and investigate the similarity in their achievements in a set
# of selected variables (per-game averages)

# Check the value of the stress index
# S ≈ 16.26%

# Highlight selected players

# Create a scatter plot of the similarity of LBA players based on the analyzed
# variables

# In the resulting scatter plot, players are displayed according to their
# similarity in the selected variables.
# Players close to each other have similar achievements, while those being at a
# higher distance show more peculiar characteristics.
# The latter are generally among the best players in one or more of the analyzed
# variables (e.g., Mike Tobey is the best rebounder league-wide; Lajae Jones is
# among the 10 best LBA players in terms of average points, rebounds, and
# assists per game; Colbey Ross and Charlie Moore are among the best assistmen).

# Define a character vector storing the names of the variables to be visualized
# via MDS plots

# Color-code the points in the map to interpret the positioning of (groups of)
# players, and assign a proper title to each MDS plot

# Optional cleanup
```

</details>

<details>
<summary>2.1.1 Interpretation Of The Color-Coded Scatter Plots (lines 439–449)</summary>

[View in the R script](06_patterns.R#L439-L449). The excerpts omit executable lines.

```text
# 2.1.1 Interpretation Of The Color-Coded Scatter Plots ########################

# Generally speaking, the value of the analyzed variables tends to increase when
# moving from right to left (apart from blocks and rebounds, which do not show
# such a trend) and from bottom to top (apart from 3-pointers made and [to some
# extent] assists).
# Consequently, players positioned in the left quadrant of the map are quite
# quite good on all these achievements but blocks and rebounds (best-performing
# players in the latter statistics are located in the top-right quadrant).
# In contrast, the bottom-right quadrant generally denotes low performance in
# the analyzed variables.
```

</details>

<details>
<summary>2.2 TEAM-LEVEL PER-GAME STATISTICS (lines 452–487)</summary>

[View in the R script](06_patterns.R#L452-L487). The excerpts omit executable lines.

```text
# 2.2 TEAM-LEVEL PER-GAME STATISTICS ###########################################

# S ≈ 18.59%

# Define a character vector storing the names of the variables to be visualized
# via MDS plots

# Color-code the points in the map to interpret the positioning of (groups of)
# teams, and assign a proper title to each MDS plot

# Optional cleanup
```

</details>

<details>
<summary>SAVE ALL PLOTS AS PNGs (lines 492–501)</summary>

[View in the R script](06_patterns.R#L492-L501). The excerpts omit executable lines.

```text
# SAVE ALL PLOTS AS PNGs #######################################################

# Save all plots and matrices as PNGs

# Optional cleanup
```

</details>

</details>

<a name="how-to-run"></a>

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> The top-eight classification uses wins and row order for ties, not the official head-to-head tiebreak procedure. Treat the correlation results as descriptive rather than causal, especially for the 16-team sample.

<a name="results-and-interpretation"></a>

# Results

## Player Correlations

Among players with at least 120 minutes, made free throws and fouls drawn showed the strongest of the highlighted relationships (r = 0.87). Assists and turnovers also rose together (r = 0.60), as did offensive rebounds and blocks (r = 0.54). The upper panel shows pairwise coefficients; crosses mark coefficients not statistically distinguishable from zero at the 5% level.

Player-level correlation matrix and network ([`01_player_corr_matrix.png`](plots_patterns/01_player_corr_matrix.png)).

![Player-level correlation matrix and network](plots_patterns/01_player_corr_matrix.png)

## Player Scatterplot Matrix

Each point is a player, coloured by whether their team was in the provisional top eight after Round 9. The matrix shows both the pooled and within-group correlations. Use the point clouds to check whether the apparent relationship holds within each group; the provisional split is not an end-of-season playoff outcome.

Scatterplot matrix of player statistics by top-eight classification ([`02_player_scatter_matrix.png`](plots_patterns/02_player_scatter_matrix.png)).

![Scatterplot matrix of player statistics by top-eight classification](plots_patterns/02_player_scatter_matrix.png)

## Team Correlations

Teams with more assists per game tended to record higher offensive eFG% (r = 0.89) and offensive ratings (r = 0.82). The relationship between made free throws and turnovers even changed sign: positive for players (r = 0.54), negative for teams (r = −0.50). A team-level relationship need not describe individual players.

Team-level correlation matrix ([`03_team_corr_matrix.png`](plots_patterns/03_team_corr_matrix.png)).

![Team-level correlation matrix](plots_patterns/03_team_corr_matrix.png)

## Player Similarity

On the player map, nearby points represent similar per-game profiles across ten measures. Reggiana players are highlighted in the first figure; the next three recolour the same positions by individual variables. In this layout, strong rebounders and shot blockers tend to appear towards the upper right. The reported stress is 16.26%, so the two-dimensional distances are approximate.

Player MDS map with Reggiana highlighted ([`04_player_similarity.png`](plots_patterns/04_player_similarity.png)).

![Player MDS map with Reggiana highlighted](plots_patterns/04_player_similarity.png)

Player MDS panels: shooting and fouls drawn ([`05_1_player_similarity_stats.png`](plots_patterns/05_1_player_similarity_stats.png)).

![Player MDS panels: shooting and fouls drawn](plots_patterns/05_1_player_similarity_stats.png)

Player MDS panels: assists, turnovers, steals, and blocks ([`05_2_player_similarity_stats.png`](plots_patterns/05_2_player_similarity_stats.png)).

![Player MDS panels: assists, turnovers, steals, and blocks](plots_patterns/05_2_player_similarity_stats.png)

Player MDS panels: offensive and defensive rebounds ([`05_3_player_similarity_stats.png`](plots_patterns/05_3_player_similarity_stats.png)).

![Player MDS panels: offensive and defensive rebounds](plots_patterns/05_3_player_similarity_stats.png)

## Team Similarity

The team map uses 22 measures, adding pace, ratings, and the offensive and defensive Four Factors to the ten traditional statistics. Find Reggiana on the first map, then follow the same position across the coloured panels to see which statistics it shares with nearby teams. Stress is 18.59%; neither axis is a performance ranking.

Team MDS map with Reggiana highlighted ([`06_team_similarity.png`](plots_patterns/06_team_similarity.png)).

![Team MDS map with Reggiana highlighted](plots_patterns/06_team_similarity.png)

Team MDS panels: shooting, rebounds, assists, turnovers, steals, and blocks ([`07_1_team_similarity_stats.png`](plots_patterns/07_1_team_similarity_stats.png)).

![Team MDS panels: shooting, rebounds, assists, turnovers, steals, and blocks](plots_patterns/07_1_team_similarity_stats.png)

Team MDS panels: fouls drawn, pace, ratings, and Offensive Four Factors ([`07_2_team_similarity_stats.png`](plots_patterns/07_2_team_similarity_stats.png)).

![Team MDS panels: fouls drawn, pace, ratings, and Offensive Four Factors](plots_patterns/07_2_team_similarity_stats.png)

Team MDS panels: Defensive Four Factors ([`07_3_team_similarity_stats.png`](plots_patterns/07_3_team_similarity_stats.png)).

![Team MDS panels: Defensive Four Factors](plots_patterns/07_3_team_similarity_stats.png)
