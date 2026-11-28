# This script leverages selected BasketballAnalyzeR functions – e.g.,
# corranalysis(), MDSmap() – to reveal patterns in data covering all games
# played during the first nine rounds of the 2026/2027 Lega Basket Serie A (LBA)
# regular season.


# Setup ########################################################################

# (Install and) load the required packages
#install.packages("ggnetwork")
#install.packages("ggplotify")
library(BasketballAnalyzeR)
library(dplyr)
library(ggnetwork)
library(ggplotify)
library(cowplot)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba.csv")
pbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba_full.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba_full.csv")

# Initialize an empty list to store all plots
list_plot <- list()

# Initialize distinct empty object to store all player-level and team-level MDS
# plots
list_plot_mds_player <- c()

list_plot_mds_team <- c()

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# Define distinct character vectors storing the titles of player-level and
# team-level MDS plots
sel_var_player_titles <- c(
  "2-Pointers Made (P2M)", "3-Pointers Made (P3M)", "Free Throws Made (FTM)",
  "Offensive Rebounds (OREB)", "Defensive Rebounds (DREB)", "Assists (AST)",
  "Turnovers (TOV)", "Steals (STL)", "Blocks (BLK)", "Fouls Drawn (FD)")

sel_var_team_titles <- c(
  sel_var_player_titles, "PACE", "Offensive Rating (ORtg)",
  "Defensive Rating (DRtg)", "Net Rating (NRtg)", "eFG% Off", "TO Ratio Off",
  "REB% Off", "FT Rate Off", "eFG% Def", "TO Ratio Def", "REB% Def",
  "FT Rate Def")

# Define a custom palette to color code players based on per-game values of
# selected statistics in MDS plots
palette_stat <- colorRampPalette(c("#000000", "#FFA500", "#FF0000"))

# Output: plots (replace these paths with real ones).
path_plot <- c(
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/01_player_corr_matrix.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/02_player_scatter_matrix.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/03_team_corr_matrix.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/04_player_similarity.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/05_1_player_similarity_stats.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/05_2_player_similarity_stats.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/05_3_player_similarity_stats.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/06_team_similarity.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/07_1_team_similarity_stats.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/07_2_team_similarity_stats.png",
  "path/to/r_for_basketball_analytics/06_patterns/plots_patterns/07_3_team_similarity_stats.png")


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


# 1. ANALYZING PAIRWISE LINEAR CORRELATION AMONG VARIABLES #####################

# Pairwise linear correlation analyzes all pairs of variables in a given set.
# Specifically, the term "pairwise" indicates that, even if more than two
# variables are jointly analyzed (...) the linear correlation coefficient
# remains a measure of bivariate association, as it evaluates direction and
# intensity of the linear relationship between all possible pairs of variables.


# 1.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS #############################

# Reconstruct the LBA power ranking (as of Round 9 of the 2026/2027 LBA regular
# season) to identify teams that are (not) virtually qualified to the playoffs
# (i.e., the first eigth ranked teams).
# This is needed to build the scatter plot matrix.
lba_ranking <- tbox_lba %>%
  select(Team, GP, W, L, PTS) %>%
  mutate(P = W * 2,
         `W%` = round(W / GP, 3) * 100,
         PD = obox_lba$PTS,
         DIFF = PTS - PD,
         Ranking = rank(desc(`W%`), ties.method = "first")) %>%
  arrange(Ranking) %>%
  mutate(Playoff = ifelse(Ranking <= 8, "Y", "N")) %>%
  relocate(Ranking, Team, P, GP, W, L, `W%`, PTS, PD, DIFF) %>%
  rename(G = GP, PS = PTS)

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
pbox_lba_ranking <- merge(pbox_lba, lba_ranking, by = "Team")

# Compute total personal fouls drawn by each players
pbox_lba_fd <- pbox_lba_full %>%
  group_by(Team, Player) %>%
  summarise(GP = sum(MIN > 0), MIN = sum(MIN), FD = sum(PFD)) %>%
  arrange(Team, desc(GP), desc(MIN))

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba_ranking (if so, all calls below return TRUE)
identical(pbox_lba_fd$Team, pbox_lba_ranking$Team) # TRUE
identical(pbox_lba_fd$Player, pbox_lba_ranking$Player) # TRUE
identical(pbox_lba_fd$GP, pbox_lba_ranking$GP) # TRUE
identical(pbox_lba_fd$MIN, pbox_lba_ranking$MIN) # TRUE

pbox_lba_ranking$FD <- pbox_lba_fd$FD

# Only retain players who played at least 120 minutes during the 2026/2027 LBA
# regular season so far
pbox_lba_ranking <- pbox_lba_ranking %>%
  subset(MIN >= 120)

# Compute per-game averages of selected statistics

attach(pbox_lba_ranking)

pbox_lba_per_game <- data.frame(
  P2M, P3M, FTM, OREB, DREB, AST, TOV, STL, BLK, FD
  ) / GP

pbox_lba_per_game <- data.frame(pbox_lba_per_game, Player = Player, Team = Team,
                                Playoff = Playoff)

detach(pbox_lba_ranking)

# Compute pairwise linear correlation between the selected numerical variables.
# The 'threshold' argument sets the correlation cutoff.
# The 'sig.level' argument sets the significance level (default: 0.95).
corrmatrix_game <- corranalysis(pbox_lba_per_game[, 1:10], threshold = 0.5)

# Optional: quickly inspect which pairs of variables exhibit a strong
# correlation between each other.
# 'cor.mtx.trunc' is a truncated version of the correlation matrix where all
# values that are lower than the correlation threshold (here set at 0.5) are set
# to zero.
corrmatrix_game$cor.mtx.trunc

# Plot a graphical representation of the correlation matrix.
# This requires ggnetwork, a package used to plot network objects with ggplot2,
# and ggplotify, which converts a plot to a 'grob' or a 'ggplot' object so that
# it joins the 'grid' and 'ggplot2' ecosystem.
corrpanels_game <- plot(corrmatrix_game, horizontal = FALSE)

# Plot the correlation matrix only
list_plot[[1]] <- corrpanels_game$corrplot +
  labs(title = "Correlation Matrix Of Selected Player-Level Statistics (Per-Game Averages)")

# Optional cleanup
rm(corrmatrix_game, corrpanels_game, lba_ranking, pbox_lba_fd, pbox_lba_ranking)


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


# 1.2 SCATTER PLOT MATRIX OF PLAYER-LEVEL STATISTICS ###########################

# When scatterplot() is given three or more variables as input, it produces a
# scatter plot matrix.
# The upper triangle of this matrix shows the values of the Pearson correlation
# coefficients (also displayed separately for the groups set by the selected
# categorical variable).
list_plot[[2]] <- scatterplot(
  pbox_lba_per_game, data.var = 1:10, z.var = "Playoff",
  title = "Scatter Plot Matrix Of Selected Player-Level Statistics (Per-Game Averages)",
  diag = list(continuous = "blankDiag"))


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


# 1.3 TEAM-LEVEL PER-GAME STATISTICS ###########################################

# Compute total fouls drawn by each team
tbox_lba_fd <- tbox_lba_full %>%
  group_by(Team) %>%
  summarise(FD = sum(PFD)) %>%
  arrange(Team)

# Double-check for perfect identity in the content of the 'Team' column (if so,
# the call below returns TRUE)
identical(tbox_lba_fd$Team, tbox_lba$Team) # TRUE

# Compute Possessions, PACE, ORtg/DRtg, Four Factors for all LBA teams
lba_FF <- fourfactors(tbox_lba, obox_lba)

# Include PACE, Ratings, and Four Factors in tbox_lba, along with total fouls
# drawn by each team
tbox_lba_ff <- tbox_lba %>%
  cbind(lba_FF[, 4:ncol(lba_FF)], tbox_lba_fd$FD) %>%
  rename(FD = `tbox_lba_fd$FD`) %>%
  mutate(NRtg = ORtg - DRtg, .after = DRtg)

# Compute per-game averages of selected statistics

attach(tbox_lba_ff)

tbox_lba_per_game <- data.frame(
  P2M, P3M, FTM, OREB, DREB, AST, TOV, STL, BLK, FD
  ) / GP

tbox_lba_per_game <- data.frame(
  tbox_lba_per_game, PACE.Off, ORtg, DRtg, NRtg, F1.Off, F2.Off, F3.Off, F4.Off,
  F1.Def, F2.Def, F3.Def, F4.Def)

detach(tbox_lba_ff)

colnames(tbox_lba_per_game) <- c("P2M", "P3M", "FTM", "OREB", "DREB", "AST",
                                 "TOV", "STL", "BLK", "FD", "PACE", "ORtg",
                                 "DRtg", "NRtg", "eFG% Off", "TO Ratio Off",
                                 "REB% Off", "FT Rate Off", "eFG% Def",
                                 "TO Ratio Def", "REB% Def", "FT Rate Def")

# Compute pairwise linear correlation between the selected numerical variables
corrmatrix_game <- corranalysis(tbox_lba_per_game, threshold = 0.5)

# Optional: inspect which pairs of variables exhibit a strong correlation
# between each other
cor_mtx_trunc_game <- as.data.frame(corrmatrix_game$cor.mtx.trunc)
cor_mtx_trunc_game <- round(cor_mtx_trunc_game, 2)
cor_mtx_trunc_game[cor_mtx_trunc_game == 0] <- "-"

# Plot a graphical representation of the correlation matrix
corrpanels_game <- plot(corrmatrix_game, horizontal = FALSE)

# Plot the correlation matrix only
list_plot[[3]] <- corrpanels_game$corrplot +
  labs(title = "Correlation Matrix Of Selected Team-Level Statistics (Per-Game Averages)")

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
rm(cor_mtx_trunc_game, corrmatrix_game, corrpanels_game, lba_FF, tbox_lba_fd,
   tbox_lba_ff)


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

# 2.1 PLAYER-LEVEL PER-GAME TRADITIONAL STATISTICS #############################

# BasketballAnalyzeR::MDSmap() is based on Kruskal's nonmetric approach, which
# is one of the many approaches proposed for MDS.
# This approach requires to minimize the so-called stress index S, a measure of
# how good is the match between the resulting matrix D^q and the input matrix ∆.
# The stress index should ideally be lower than 20%.

# Consider players who played at least 120 minutes during the 2026/2027 LBA
# regular season, and investigate the similarity in their achievements in a set
# of selected variables (per-game averages)
pbox_lba_mds <- MDSmap(pbox_lba_per_game[, 1:10])

# Check the value of the stress index
pbox_lba_mds$stress # S ≈ 16.26%

# Highlight selected players
player_sel <- which(pbox_lba_per_game$Team == team_analyzed)

# Create a scatter plot of the similarity of LBA players based on the analyzed
# variables
list_plot[[4]] <- plot(
  pbox_lba_mds,
  title =
    "Similarity Of LBA Players Based On Selected Statistics (Per-Game Averages)",
  labels = pbox_lba_per_game$Player, subset = player_sel, col.subset="#000080")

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
sel_var_player <- colnames(pbox_lba_per_game)
sel_var_player <- sel_var_player[1:10]

# Color-code the points in the map to interpret the positioning of (groups of)
# players, and assign a proper title to each MDS plot
for (i in 1:length(sel_var_player)) {
  list_plot_mds_player <- c(list_plot_mds_player, plot(
    pbox_lba_mds, z.var = sel_var_player[i], level.plot = FALSE,
    title = sel_var_player_titles[i], labels = pbox_lba_per_game$Player,
    palette = palette_stat))
  rm(i)
}

list_plot[[5]] <- plot_grid(plotlist = list_plot_mds_player[c(1:3, 10)], nrow=2,
                            ncol = 2)

list_plot[[6]] <- plot_grid(plotlist = list_plot_mds_player[6:9], nrow = 2,
                            ncol = 2)

list_plot[[7]] <- plot_grid(plotlist = list_plot_mds_player[c(4, 5)], nrow = 2)

# Optional cleanup
rm(list_plot_mds_player, pbox_lba_mds, pbox_lba_per_game, player_sel,
   sel_var_player, sel_var_player_titles)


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


# 2.2 TEAM-LEVEL PER-GAME STATISTICS ###########################################

tbox_lba_mds <- MDSmap(tbox_lba_per_game)

tbox_lba_mds$stress # S ≈ 18.59%

list_plot[[8]] <- plot(
  tbox_lba_mds,
  title =
    "Similarity Of LBA Teams Based On Selected Statistics (Per-Game Averages)",
  labels = tbox_lba$Team, label_size = 4,
  subset = which(tbox_lba$Team == team_analyzed), col.subset = "#000080")

# Define a character vector storing the names of the variables to be visualized
# via MDS plots
sel_var_team <- colnames(tbox_lba_per_game)

# Color-code the points in the map to interpret the positioning of (groups of)
# teams, and assign a proper title to each MDS plot
for (i in 1:length(sel_var_team)) {
  list_plot_mds_team <- c(list_plot_mds_team, plot(
    tbox_lba_mds, z.var = sel_var_team[i], level.plot = FALSE,
    title = sel_var_team_titles[i], labels = tbox_lba$Team,
    palette = palette_stat))
  rm(i)
}

list_plot[[9]] <- plot_grid(plotlist = list_plot_mds_team[1:9], nrow = 3,
                            ncol = 3)

list_plot[[10]] <- plot_grid(plotlist = list_plot_mds_team[10:18], nrow = 3,
                             ncol = 3)

list_plot[[11]] <- plot_grid(plotlist = list_plot_mds_team[19:22], nrow = 2)

# Optional cleanup
rm(list_plot_mds_team, tbox_lba_mds, tbox_lba_per_game, sel_var_team,
   sel_var_team_titles, team_analyzed)


# SAVE ALL PLOTS AS PNGs #######################################################

# Save all plots and matrices as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[[i]], plot = list_plot[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300) 
  rm(i)
}

# Optional cleanup
rm(list_plot, path_plot, palette_stat)
