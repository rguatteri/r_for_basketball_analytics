# Patterns in Player and Team Statistics

This analysis uses `BasketballAnalyzeR::corranalysis()` and `BasketballAnalyzeR::MDSmap()` to investigate relationships between game variables and examine similarities between players or teams.

> Correlation is generally defined as a linear relationship between two numerical variables. Its strength is defined using concordance indices, the most widely used being Pearson's correlation coefficient. The value of this index ranges from –1 to 1, with the extremes representing perfect (negative and positive, respectively) correlation. Pearson's correlation coefficients between all possible variables' pairs (pairwise linear correlation) are usually collected in a squared, symmetric matrix called correlation matrix.

> Similarities across individuals can be visualized by means of multivariate data analysis methods. Among them, Multidimensional Scaling (MDS) is a nonlinear dimensionality reduction method that, starting from a dissimilarity matrix, plots a map visualizing the level of similarity of individual cases of a dataset. In `BasketballAnalyzeR::MDSmap()`, MDS is implemented via Kruskal's nonmetric approach, which requires to minimize the stress index (*S*). This index (which should ideally be lower than 20%) is a measure of how good is the match between the input and output matrices.

## Contents

| File/Directory | Purpose |
|---|---|
| [`06_patterns.R`](06_patterns.R) | R script containing the complete analysis |
| [`plots_patterns/`](plots_patterns/) | 11 result PNG figures |

## Dependencies and Input Data

The `06_patterns.R` script requires `BasketballAnalyzeR`, `dplyr`, `ggnetwork`, `ggplotify`, and `cowplot`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv), [`tbox_lba_full.csv`](../00_data/tables_data/tbox_lba_full.csv), [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv), and [`pbox_lba_full.csv`](../00_data/tables_data/pbox_lba_full.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Player-Level Relationships:** compute ten per-40-minute statistics for players with at least 150 recorded minutes; use Pearson correlations and a scatterplot matrix to examine the relationships.
- **Team-Level Relationships:** combine team-level, per-game measures with Pace, Ratings, and Offensive and Defensive Four Factors; the correlation workflow uses a threshold of 0.50 for the truncated correlation output.
- **Similarity Maps:** use nonmetric multidimensional scaling (MDS) to place similar player or team profiles near one another in two dimensions; colour-code the same maps one statistic at a time to see which measures help explain the positions.

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ If you switch the focus team, update `team_analyzed` and set it to a team name as stored in the player summaries.

# Results

## Correlation Between Player-Level Statistics

The picture below displays a graphical representation of the correlation matrix for selected player-level statistics ([`01_player_corr_matrix.png`](plots_patterns/01_player_corr_matrix.png)). The lower triangle lists Pearson's correlation coefficients; crosses mark coefficients that are not statistically distinguishable from zero at the 5% significance level. The upper triangle displays stylized ellipses to provide a rough idea of the shape of the relationship corresponding to each coefficient. A colored blue-red scale is used to denote negative and positive correlation, respectively, with intensity proportional to the correlation strength.

![Player-level correlation matrix and network](plots_patterns/01_player_corr_matrix.png)

Among players with at least 150 minutes, free throws made and personal fouls drawn show the strongest of the highlighted relationships (*r* = 0.84). Turnovers seem to rise together with assists (*r* = 0.49) and personal fouls drawn (*r* = 0.50). Defensive rebounds positively correlate with offensive rebounds (*r* = 0.56) and blocks (*r* = 0.55). Offensive rebounds correlate positively with two-pointers made (*r* = 0.52) and blocks (*r* = 0.61), but negatively with three-pointers made (*r* = –0.61) and assists (*r* = –0.51). Last, steals seem to exhibit no strong linear correlation with any other variable included in this analysis.

### Player-Level Scatter Plot Matrix

The picture below displays the aforementioned correlation matrix as a scatter plot matrix ([`02_player_scatter_matrix.png`](plots_patterns/02_player_scatter_matrix.png)). In the scatter plots (displayed in place of the stylized ellipses), each point is a player, coloured by whether their team was virtually qualified to the Playoff (i.e., in the provisional top eight) as of Round 12. The upper triangle shows the values of the Pearson correlation coefficients, also displayed separately for the groups set by the selected categorical variable (i.e., the presence or absence in the provisional top eight). The last two rows and the last column display univariate analysis of the game variables: histograms (separately for the two variables) and boxplots.

![Scatterplot matrix of player statistics by top-eight classification](plots_patterns/02_player_scatter_matrix.png)

Interestingly, when two variables are strongly (*r* > 0.50) correlated with each other in a positive way, the correlation is almost always stronger for players of teams that are virtually qualified to the Playoff (apart from free throws made and fouls drawn). This seems to suggest that players in the best performing teams tend to strengthen the positive synergies between their game variables.

## Correlation Between Team-Level Statistics

The picture below displays a graphical representation of the correlation matrix for selected team-level statistics ([`03_team_corr_matrix.png`](plots_patterns/03_team_corr_matrix.png)).

![Team-level correlation matrix](plots_patterns/03_team_corr_matrix.png)

Teams recording more assists per game tend to record higher eFG% Off (*r* = 0.78), Offensive Rating (*r* = 0.72), Net Rating (*r* = 0.72), and three-pointers made (*r* = 0.79); the latter also tend to rise together with Pace (*r* = 0.55). Assists also increase with steals (*r* = 0.59) and Pace (*r* = 0.62).

Free throws made seem to increase with decreasing REB% Def (*r* = -0.51) and TO Ratio Off values (*r* = -0.51). Surprisingly, there is a strong negative correlation between blocks and Defensive Rating (*r* = -0.66), as well as between defensive rebounds and steals (*r* = -0.59).

The positive correlation observed at player-level between free throws made and personal fouls drawn is even stronger at team-level (*r* = 0.90); fouls drawn rise with Offensive Rating as well (*r* = 0.55). Conversely, the relationship between turnovers and personal fouls drawn changed sign (*r* = 0.50 for players, *r* = –0.61 for teams), proving that a team-level relationship doesn't necessarily hold at player-level.

## Player-Level Similarity

The picture below displays players according to their similarity based on selected statistics; Pallacanestro Reggiana players are highlighted ([`04_player_similarity.png`](plots_patterns/04_player_similarity.png)).

![Player MDS map with Reggiana highlighted](plots_patterns/04_player_similarity.png)

Nearby players have similar profiles across the analyzed variables, while those being at a higher distance show more peculiar characteristics. The latter are generally among the best players in one or more of the analyzed variables: for instance, Mike Tobey is the best rebounder league-wide, while Colbey Ross and Charlie Moore are among the best assistmen. Notably, the reported stress index is 16.22%, so the two-dimensional distances are approximate.

In the three pictures below, the same positions are colour-coded by individual variables ([`05_1_player_similarity_stats.png`](plots_patterns/05_1_player_similarity_stats.png); [`05_2_player_similarity_stats.png`](plots_patterns/05_2_player_similarity_stats.png); [`05_3_player_similarity_stats.png`](plots_patterns/05_3_player_similarity_stats.png)).

![Player MDS panels: shooting and fouls drawn](plots_patterns/05_1_player_similarity_stats.png)

![Player MDS panels: assists, turnovers, steals, and blocks](plots_patterns/05_2_player_similarity_stats.png)

![Player MDS panels: offensive and defensive rebounds](plots_patterns/05_3_player_similarity_stats.png)

In this layout, the value of the analyzed variables generally increases when moving from right to left (apart from three-pointers made and assists, which show the opposite trend) and from bottom to top. Consequently, players positioned in the left quadrant of the map are quite good on all these achievements, while strong assistmen and three-point shooters tend to appear towards the upper right. Last, the bottom-right quadrant generally denotes low performance in the analyzed variables.

## Team-Level Similarity

The picture below displays teams according to their similarity based on selected statistics; the reported stress index here is 15.17% ([`06_team_similarity.png`](plots_patterns/06_team_similarity.png)).

![Team MDS map with Reggiana highlighted](plots_patterns/06_team_similarity.png)

The team map uses 22 measures, adding Pace, Ratings, and the Offensive and Defensive Four Factors to the ten traditional statistics. Based on these statistics, the same positions are colour-coded in the three pictures below ([`07_1_team_similarity_stats.png`](plots_patterns/07_1_team_similarity_stats.png); [`07_2_team_similarity_stats.png`](plots_patterns/07_2_team_similarity_stats.png); [`07_3_team_similarity_stats.png`](plots_patterns/07_3_team_similarity_stats.png)).

![Team MDS panels: shooting, rebounds, assists, turnovers, steals, and blocks](plots_patterns/07_1_team_similarity_stats.png)

![Team MDS panels: fouls drawn, pace, ratings, and Offensive Four Factors](plots_patterns/07_2_team_similarity_stats.png)

![Team MDS panels: Defensive Four Factors](plots_patterns/07_3_team_similarity_stats.png)
