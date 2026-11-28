# This script leverages the BasketballAnalyzeR::radialprofile() function to
# produce radial plots, which can be used to visualize teams' and players'
# profiles.
# In radial plots, numeric values are plotted as distances from the center of a
# circular field, in the directions defined by angles obtained by dividing the
# 360-degree angle as many times as the number of considered variables (!).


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


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)
library(cowplot)

# Load the required data sets (replace these paths with real ones)
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba.csv")
pbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba_full.csv")

# Compute total personal fouls drawn by each players
pbox_lba_fd <- pbox_lba_full %>%
  group_by(Team, Player) %>%
  summarise(GP = sum(MIN > 0), MIN = sum(MIN), FD = sum(PFD)) %>%
  arrange(Team, desc(GP), desc(MIN))

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba (if so, all calls below return TRUE)
identical(pbox_lba_fd$Team, pbox_lba$Team) # TRUE
identical(pbox_lba_fd$Player, pbox_lba$Player) # TRUE
identical(pbox_lba_fd$GP, pbox_lba$GP) # TRUE
identical(pbox_lba_fd$MIN, pbox_lba$MIN) # TRUE

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# Initialize empty lists to store plots produced by each radialprofile() call
list_plot_pts_rad <- list()
list_plot_reb_rad <- list()
list_plot_ast_rad <- list()
list_plot_stocks_rad <- list()
list_plot_team_players <- list()

# Initialize an empty list to store plots to be saved
list_plot <- list()

# Output: radial plots (replace these paths with real ones)
path_plot <- c(
  "path/to/r_for_basketball_analytics/04_player_profile/plots_player_profile/01_lba_best_scorers_profile.png",
  "path/to/r_for_basketball_analytics/04_player_profile/plots_player_profile/02_lba_best_rebounders_profile.png",
  "path/to/r_for_basketball_analytics/04_player_profile/plots_player_profile/03_lba_best_assistmen_profile.png",
  "path/to/r_for_basketball_analytics/04_player_profile/plots_player_profile/04_lba_best_stocks_profile.png",
  "path/to/r_for_basketball_analytics/04_player_profile/plots_player_profile/05_team_players_profile.png")


# 1. PROFILE OF THE 10 BEST LBA SCORERS (PPG) ##################################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average points per game (PPG) scored by each such player, and retain
# the 10 best LBA scorers (i.e., averaging the most PPG)
lba_top_pts <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(GP >= 5) %>%
  mutate(PPG = PTS / GP,
         `PPG Ranking` = rank(desc(`PPG`), ties.method = "min")) %>%
  filter(`PPG Ranking` %in% c(1:10)) %>%
  arrange(`PPG Ranking`)

# Define a function to select variables to be featured in radial plots
df_rad <- function(df) {
  attach(df)
  df_top_rad <- data.frame(P2M, P3M, FTM, OREB, DREB, AST, TOV, STL, BLK, FD)/GP
  detach(df)
  return(df_top_rad)
}

lba_top_pts_rad <- df_rad(lba_top_pts)

# Create standardized radial plots for the 10 best LBA scorers
list_plot_pts_rad <- radialprofile(data = lba_top_pts_rad, std = TRUE,
                                   title = lba_top_pts$Player, ncol.arrange = 5)

list_plot[[1]] <- plot_grid(plotlist = list_plot_pts_rad, nrow = 2, ncol = 5)

# Optional cleanup
rm(lba_top_pts, lba_top_pts_rad, list_plot_pts_rad)


# 2. PROFILE OF THE 10 BEST LBA REBOUNDERS (RPG) ###############################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average rebounds per game (RPG) recorded by each such player, and
# retain the 10 best LBA rebounders (i.e., averaging the most RPG)
lba_top_reb <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(GP >= 5) %>%
  mutate(RPG = (OREB + DREB) / GP,
         `RPG Ranking` = rank(desc(`RPG`), ties.method = "min")) %>%
  filter(`RPG Ranking` %in% c(1:10)) %>%
  arrange(`RPG Ranking`)

# Select variables to be featured in radial plots
lba_top_reb_rad <- df_rad(lba_top_reb)

# Create standardized radial plots for the 10 best LBA rebounders
list_plot_reb_rad <- radialprofile(data = lba_top_reb_rad, std = TRUE,
                                   title = lba_top_reb$Player, ncol.arrange = 5)

list_plot[[2]] <- plot_grid(plotlist = list_plot_reb_rad, nrow = 2, ncol = 5)

# Optional cleanup
rm(lba_top_reb, lba_top_reb_rad, list_plot_reb_rad)


# 3. PROFILE OF THE 10 BEST LBA ASSISTMEN (APG) ################################

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average assists per game (APG) recorded by each such player, and
# retain the 10 best LBA assistmen (i.e., averaging the most APG)
lba_top_ast <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(GP >= 5) %>%
  mutate(APG = AST / GP,
         `APG Ranking` = rank(desc(`APG`), ties.method = "min")) %>%
  filter(`APG Ranking` %in% c(1:10)) %>%
  arrange(`APG Ranking`)

# Select variables to be featured in radial plots
lba_top_ast_rad <- df_rad(lba_top_ast)

# Create standardized radial plots for the 10 best LBA rebounders
list_plot_ast_rad <- radialprofile(data = lba_top_ast_rad, std = TRUE,
                                   title = lba_top_ast$Player, ncol.arrange = 5)

list_plot[[3]] <- plot_grid(plotlist = list_plot_ast_rad, nrow = 2, ncol = 5)

# Optional cleanup
rm(lba_top_ast, lba_top_ast_rad, list_plot_ast_rad)


# 4. PROFILE OF THE 10 BEST LBA PLAYERS BY STOCKS (STEALS + BLOCKS) PER-GAME ####

# Attach personal fouls drawn by each player to pbox_lba, filter for players who
# played at least five games over the 2026/2027 LBA regular season so far,
# compute average STOCKS per game (SPG) recorded by each such player, and
# retain the 10 best LBA players by STOCKS (i.e., averaging the most SPG)
lba_top_stocks <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(GP >= 5) %>%
  mutate(STOCKS = STL + BLK,
         SPG = STOCKS / GP,
         `SPG Ranking` = rank(desc(`SPG`), ties.method = "min")) %>%
  filter(`SPG Ranking` %in% c(1:10)) %>%
  arrange(`SPG Ranking`)

# Select variables to be featured in radial plots
lba_top_stocks_rad <- df_rad(lba_top_stocks)

# Create standardized radial plots for the 10 best LBA rebounders
list_plot_stocks_rad <- radialprofile(data = lba_top_stocks_rad, std = TRUE,
                                      title = lba_top_stocks$Player,
                                      ncol.arrange = 4)

list_plot[[4]] <- plot_grid(plotlist = list_plot_stocks_rad, nrow = 3, ncol = 4)

# Optional cleanup
rm(lba_top_stocks, lba_top_stocks_rad, list_plot_stocks_rad)


# 5. PLAYERS' PROFILE OF A SELECTED TEAM #######################################

# Attach personal fouls drawn by each player to pbox_lba, then filter for
# players of a selected team who played at least five games over the 2026/2027
# LBA regular season so far
team_players <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(Team == team_analyzed & GP >= 5)

# Select variables to be featured in radial plots
team_players_rad <- df_rad(team_players)

# Create standardized radial plots for players of the selected team
list_plot_team_players <- radialprofile(data = team_players_rad, std = TRUE,
                                        title = team_players$Player,
                                        ncol.arrange = 5)

list_plot[[5]] <- plot_grid(plotlist = list_plot_team_players, nrow=2, ncol=5)

# Optional cleanup
rm(list_plot_team_players, pbox_lba_fd, team_players, team_players_rad,
   team_analyzed, df_rad)

# Save radial plots as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[i], plot = list_plot[[i]], width = 1625,
         height = 750, units = "px", dpi = 300)
  rm(i)
}

# N.B. Manually saving each radial plot arrangement to PNG might actually be the
# best export method.
# Indeed the workflow designed here creates a black band separating radial plots
# into rows and/or columns.

# Optional cleanup
rm(list_plot, path_plot)
