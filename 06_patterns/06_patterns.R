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
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba.csv")
pbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba_full.csv",
                          check.names = FALSE)
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba_full.csv",
                          check.names = FALSE)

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


# 1. ANALYZING PAIRWISE LINEAR CORRELATION AMONG VARIABLES #####################


# 1.1 PLAYER-LEVEL PER-40-MINUTE TRADITIONAL STATISTICS ########################

# Reconstruct the LBA power ranking (as of Round 12 of the 2026/2027 LBA regular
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

# The obtained power ranking correctly identify the teams that are (not)
# virtually qualified to the post-season (which is its main purpose), apart from
# Verona and Udine (tied with 12 points), which the official LBA power ranking
# classifies as 8th and 9th, respectively.
# That said, it is worth mentioning that many teams' positions are swappwed
# compared to the power ranking featured on the official LBA website as of Round
# 12 of the 2026/2027 LBA regular season.
# The underlying reason of this difference is that, when two (or more) teams are
# tied for the same number of wins (W) / points (P) / win percentage (`W%`),
# direct matches/fixtures are taken into account to determine which team is
# ranked first.
# On Round 9, Verona defeated Udine 97–89, hence their respective rankings.

lba_ranking[lba_ranking$Team == "Verona", "Playoff"] <- "Y"
lba_ranking[lba_ranking$Team == "Udine", "Playoff"] <- "N"

# Merge the pbox_lba and lba_ranking data frames
pbox_lba_ranking <- merge(pbox_lba, lba_ranking, by = "Team")

# Compute total personal fouls drawn by each players
pbox_lba_fd <- pbox_lba_full %>%
  group_by(Team, Player) %>%
  summarise(GP = sum(MIN > 0), MIN = sum(MIN), FD = sum(PFD)) %>%
  arrange(Team, desc(GP), desc(MIN))

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba_ranking (if so, all calls below return TRUE)
identical(pbox_lba_fd$Team, pbox_lba_ranking$Team)
identical(pbox_lba_fd$Player, pbox_lba_ranking$Player)
identical(pbox_lba_fd$GP, pbox_lba_ranking$GP)
identical(pbox_lba_fd$MIN, pbox_lba_ranking$MIN)

pbox_lba_ranking$FD <- pbox_lba_fd$FD

# Only retain players who played at least 150 minutes during the 2026/2027 LBA
# regular season so far
pbox_lba_ranking <- pbox_lba_ranking %>%
  subset(MIN >= 150)

# Compute per-40-minute averages of selected statistics

attach(pbox_lba_ranking)

pbox_lba_40_min <- data.frame(
  P2M, P3M, FTM, OREB, DREB, AST, TOV, STL, BLK, FD
  ) / MIN *40

pbox_lba_40_min <- data.frame(Player = Player, Team = Team, Playoff = Playoff,
                              pbox_lba_40_min)

detach(pbox_lba_ranking)

# Compute pairwise linear correlation between the selected numerical variables.
# The 'threshold' argument sets the correlation cutoff.
# The 'sig.level' argument sets the significance level (default: 0.95).
corrmatrix_min <- corranalysis(pbox_lba_40_min[, 4:ncol(pbox_lba_40_min)],
                               threshold = 0.5)

# Optional: quickly inspect which pairs of variables exhibit a strong
# correlation between each other.
# 'cor.mtx.trunc' is a truncated version of the correlation matrix where all
# values that are lower than the correlation threshold (here set at 0.5) are set
# to zero.
corrmatrix_min$cor.mtx.trunc

# Plot a graphical representation of the correlation matrix.
# This requires ggnetwork, a package used to plot network objects with ggplot2,
# and ggplotify, which converts a plot to a 'grob' or a 'ggplot' object so that
# it joins the 'grid' and 'ggplot2' ecosystem.
corrpanels_min <- plot(corrmatrix_min, horizontal = FALSE)

# Plot the correlation matrix only
list_plot[[1]] <- corrpanels_min$corrplot +
  labs(title = "Correlation Matrix Of Selected Player-Level Statistics (Per-40-Minute Averages)")

# Optional cleanup
rm(corrmatrix_min, corrpanels_min, lba_ranking, pbox_lba_fd, pbox_lba_ranking)


# 1.2 SCATTER PLOT MATRIX OF PLAYER-LEVEL STATISTICS ###########################

# When scatterplot() is given three or more variables as input, it produces a
# scatter plot matrix.
# The upper triangle of this matrix shows the values of the Pearson correlation
# coefficients (also displayed separately for the groups set by the selected
# categorical variable).
list_plot[[2]] <- scatterplot(
  pbox_lba_40_min, data.var = 4:ncol(pbox_lba_40_min), z.var = "Playoff",
  title = "Scatter Plot Matrix Of Selected Player-Level Statistics (Per-40-Minute Averages)",
  diag = list(continuous = "blankDiag"))


# 1.3 TEAM-LEVEL PER-GAME STATISTICS ###########################################

# Compute total fouls drawn by each team
tbox_lba_fd <- tbox_lba_full %>%
  group_by(Team) %>%
  summarise(FD = sum(PFD)) %>%
  arrange(Team)

# Double-check for perfect identity in the content of the 'Team' column (if so,
# the call below returns TRUE)
identical(tbox_lba_fd$Team, tbox_lba$Team)

# Compute Possessions, PACE, ORtg/DRtg, and Four Factors for all LBA teams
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

# Optional cleanup
rm(cor_mtx_trunc_game, corrmatrix_game, corrpanels_game, lba_FF, tbox_lba_fd,
   tbox_lba_ff)


# 2. VISUALIZING SIMILARITIES ACROSS INDIVIDUALS ###############################


# 2.1 PLAYER-LEVEL PER-MINUTE TRADITIONAL STATISTICS ###########################

# Consider players who played at least 150 minutes during the 2026/2027 LBA
# regular season, and investigate the similarity in their achievements in a set
# of selected variables (per-game averages)
pbox_lba_mds <- MDSmap(pbox_lba_40_min[, 4:ncol(pbox_lba_40_min)])

# Check the value of the stress index
pbox_lba_mds$stress

# Highlight selected players
player_sel <- which(pbox_lba_40_min$Team == team_analyzed)

# Create a scatter plot of the similarity of LBA players based on the analyzed
# variables
list_plot[[4]] <- plot(
  pbox_lba_mds,
  title =
    "Similarity Of LBA Players Based On Selected Statistics (Per-40-Minute Averages)",
  labels = pbox_lba_40_min$Player, subset = player_sel, col.subset = "#000080")

# Define a character vector storing the names of the variables to be visualized
# via MDS plots
sel_var_player <- colnames(pbox_lba_40_min)
sel_var_player <- sel_var_player[4:ncol(pbox_lba_40_min)]

# Color-code the points in the map to interpret the positioning of (groups of)
# players, and assign a proper title to each MDS plot
for (i in 1:length(sel_var_player)) {
  list_plot_mds_player <- c(list_plot_mds_player, plot(
    pbox_lba_mds, z.var = sel_var_player[i], level.plot = FALSE,
    title = sel_var_player_titles[i], labels = pbox_lba_40_min$Player,
    palette = palette_stat))
  rm(i)
}

list_plot[[5]] <- plot_grid(plotlist = list_plot_mds_player[c(1:3, 10)],
                            nrow = 2, ncol = 2)

list_plot[[6]] <- plot_grid(plotlist = list_plot_mds_player[6:9], nrow = 2,
                            ncol = 2)

list_plot[[7]] <- plot_grid(plotlist = list_plot_mds_player[c(4, 5)], nrow = 2)

# Optional cleanup
rm(list_plot_mds_player, pbox_lba_mds, pbox_lba_40_min, player_sel,
   sel_var_player, sel_var_player_titles)


# 2.2 TEAM-LEVEL PER-GAME STATISTICS ###########################################

tbox_lba_mds <- MDSmap(tbox_lba_per_game)

tbox_lba_mds$stress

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
