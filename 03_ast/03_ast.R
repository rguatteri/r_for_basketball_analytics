# This script leverages the BasketballAnalyzeR::scatterplot() function to
# investigate the assist performance of all teams competing in the 2026/2027
# Lega Basket Serie A (LBA) regular season by means of scatter plots.


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
obox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba_full.csv",
                          check.names = FALSE)
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba_full.csv",
                          check.names = FALSE)

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in tables
team_analyzed_title <- "Pallacanestro Reggiana"

# Filter tbox_lba_full so as to only retain Round and Game values of games
# played by the team of interest.
# This is required to subsequently retrieve the names of the teams already faced
# by the team of interest so far during the 2026/2027 LBA regular season.
team_round_game <- tbox_lba_full %>%
  filter(Team == team_analyzed) %>%
  select(Round, Game)

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the 2026/2027 LBA regular season.
# The filtering join function semi_join() filters rows from tbox_lba_full.
# This way, teams are listed based on the (chronological) order they were faced
# by the analyzed team.
teams_faced <- tbox_lba_full %>%
  semi_join(team_round_game, by = c("Round", "Game")) %>%
  filter(Team != team_analyzed) %>%
  arrange(Date, Round, Game) %>%
  pull(Team) %>%
  as.character()

# Optional cleanup
rm(team_round_game)

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest
teams_toface <- setdiff(tbox_lba$Team, c(teams_faced, team_analyzed))

# Initialize an empty list to store all plots
list_plot <- list()

# Initialize an empty list to store all tables
list_tables <- list()

team <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face",
          "League Average")

# Define a custom palette to color code labels based on the average points
# scored per game
palette_ast_lba <- colorRampPalette(c("#000000", "#FFA500", "#8B0000"))

# Output: scatter plots (replace these paths with real ones)
path_plot <- c(
  "path/to/r_for_basketball_analytics/03_ast/plots_ast/01_avg_ast_lba.png",
  "path/to/r_for_basketball_analytics/03_ast/plots_ast/02_avg_ast_lba_opp.png",
  "path/to/r_for_basketball_analytics/03_ast/plots_ast/03_avg_ast_lba_players.png",
  "path/to/r_for_basketball_analytics/03_ast/plots_ast/04_avg_ast_lba_players_zoom.png")

# Output: tables (replace these paths with real ones)
path_table <- c(
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/01_avg_ast_lba.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/02_avg_ast_lba_opp.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/03_gbg_ast_team.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/04_gbg_ast_team_opp.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/05_avg_ast_lba_players_top10.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/06_avg_tov_lba_players_top10.csv",
  "path/to/r_for_basketball_analytics/03_ast/tables_ast/07_avg_ast_tov_team_players.csv")


# 1. AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME OF LBA TEAMS ##############

# Define a function to rank LBA teams based on average points, assists and
# turnovers per game, as well as on the assist-to-turnover ratio
avg_ast <- function(box_lba) {
  avg_ast_df <- box_lba %>%
    select(Team, GP, PTS, AST, TOV) %>%
    mutate(`AVG PTS` = (PTS / GP),
           `AVG PTS Ranking` = rank(desc(`AVG PTS`), ties.method = "min"),
           `AVG AST` = AST / GP,
           `AVG AST Ranking` = rank(desc(`AVG AST`), ties.method = "min"),
           `AVG TOV` = TOV / GP,
           `AVG TOV Ranking` = rank(`AVG TOV`, ties.method = "min"),
           `AST/TO` = AST / TOV,
           `AST/TO Ranking` = rank(desc(`AST/TO`), ties.method = "min")) %>%
    relocate(AST, .before = `AVG AST`) %>%
    relocate(TOV, .before = `AVG TOV`)
  return(avg_ast_df)
}

avg_ast_lba <- avg_ast(tbox_lba)

avg_ast_lba_opp <- avg_ast(obox_lba)

# Select variables to be featured in the scatter plots

sp_avg_ast_lba <- avg_ast_lba %>%
  select(`AVG AST`, `AVG TOV`, `AVG PTS`)

sp_avg_ast_lba_opp <- avg_ast_lba_opp %>%
  select(`AVG AST`, `AVG TOV`, `AVG PTS`)

# Define a function to create a scatter plot investigating the relationship
# between average assists and turnovers per game of all LBA teams, and color
# code labels based on the average points scored per game
sp_avg_ast <- function(avg_ast_df) {
  scatterplot(avg_ast_df, data.var = c("AVG AST", "AVG TOV"), z.var = "AVG PTS",
              palette = palette_ast_lba, labels = tbox_lba$Team, label_size = 4,
              title = "Average Assists Vs. Turnovers Of LBA Teams")
}

list_plot[[1]] <- sp_avg_ast(sp_avg_ast_lba)

list_plot[[2]] <- sp_avg_ast(sp_avg_ast_lba_opp)

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced
avg_ast_stats <- function(avg_ast_df, team_tofilter = NULL) {
  # By setting the default value of 'team_tofilter' to NULL, the 'if' block
  # below filters avg_sc_df for the team(s) to filter by only if the
  # 'team_tofilter' argument is actually provided with the names of those teams
  # (i.e., if 'team_tofilter' is NOT NULL)
  if (!is.null(team_tofilter)) {
    avg_ast_df <- avg_ast_df %>%
      filter(Team %in% .env$team_tofilter)
  }
  avg_ast_df_stats <- avg_ast_df %>%
    select(`AVG PTS`, `AVG AST`, `AVG TOV`, `AST/TO`) %>%
    summarise(across(everything(), ~ mean(.x, na.rm = TRUE))) %>%
    mutate(across(everything(), ~ round(.x, digits = 2))) %>%
    rename(`AVG AST/TO` = `AST/TO`)
  return(avg_ast_df_stats)
}

list_tables[[1]] <- cbind(
  data.frame(Team = team),
  rbind(avg_ast_stats(avg_ast_lba, team_analyzed),
        avg_ast_stats(avg_ast_lba, teams_faced),
        avg_ast_stats(avg_ast_lba, teams_toface),
        avg_ast_stats(avg_ast_lba)))

list_tables[[2]] <- cbind(
  data.frame(Team = team),
  rbind(avg_ast_stats(avg_ast_lba_opp, team_analyzed),
        avg_ast_stats(avg_ast_lba_opp, teams_faced),
        avg_ast_stats(avg_ast_lba_opp, teams_toface),
        avg_ast_stats(avg_ast_lba_opp)))

# Optional cleanup
rm(avg_ast_lba, avg_ast_lba_opp, sp_avg_ast_lba, sp_avg_ast_lba_opp,
   avg_ast_stats, sp_avg_ast)


# 2. GAME-BY-GAME ASSISTS VS. TURNOVERS + POINTS: FOCUS ON A SELECTED TEAM #####

# (Define a function to) investigate the game-by-game scoring, assist and
# turnover performances of both the team of interest and its opponents for all
# games played by the team of interest during the 2026/2027 LBA regular season

tbox_team_full <- tbox_lba_full %>%
  subset(Team == team_analyzed) %>%
  mutate(GP = 1L, .before = 1)

obox_team_full <- obox_lba_full %>%
  subset(Team == team_analyzed) %>%
  select(-c(PTS, AST, TOV)) %>%
  rename(PTS = OppPTS, AST = OppAST, TOV = OppTOV) %>%
  mutate(GP = 1L, .before = 1)

gbg_ast <- function(box_team_full) {
  gbg_ast_df <- box_team_full %>%
    avg_ast() %>%
    mutate(Opponent = paste(tbox_team_full$Round, teams_faced, sep = " - "),
           .before = 1) %>%
    select(-c(Team, GP, `AVG PTS`, `AVG AST`, `AVG TOV`)) %>%
    rename(`PTS Ranking` = `AVG PTS Ranking`, `AST Ranking` = `AVG AST Ranking`,
           `TOV Ranking` = `AVG TOV Ranking`)
  return(gbg_ast_df)
}

gbg_ast_team <- gbg_ast(tbox_team_full)

gbg_ast_opp <- gbg_ast(obox_team_full)

# Retain selected statistics for the team of interest and the teams it faced
list_tables[[3]] <- gbg_ast_team %>%
  select(Opponent, PTS, AST, TOV, `AST/TO`) %>%
  mutate(`AST/TO` = round(`AST/TO`, 2))

list_tables[[4]] <- gbg_ast_opp %>%
  select(Opponent, PTS, AST, TOV, `AST/TO`) %>%
  mutate(`AST/TO` = round(`AST/TO`, 2))

# Optional cleanup
rm(gbg_ast_opp, gbg_ast_team, obox_team_full, tbox_team_full, gbg_ast)


# 3. PLAYER AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME ####################

# Investigate the average scoring, assist and turnover performances of players
# who played at least 150 minutes over the 2026/2027 LBA regular season so far
pbox_lba_ast <- pbox_lba %>%
  subset(MIN >= 150)

# Highlight players of a selected team (to be provided to the 'subset' argument
# of the scatterplot() function)
team_players <- which(pbox_lba_ast$Team == team_analyzed)

# Select variables to be featured in the scatter plot
attach(pbox_lba_ast)
sp_pbox_lba_ast <- data.frame(AST, TOV, PTS) / GP
colnames(sp_pbox_lba_ast) <- c("AVG AST", "AVG TOV", "AVG PTS")
detach(pbox_lba_ast)

list_plot[[3]] <- scatterplot(
  sp_pbox_lba_ast, data.var = c("AVG AST", "AVG TOV"), z.var = "AVG PTS",
  palette = palette_ast_lba, labels = pbox_lba_ast$Player, label_size = 3,
  subset = team_players, col.subset = "#000080",
  title = "Average Assists Vs. Turnovers Of LBA Players")

# Zoom into the subset of the Cartesian plane corresponding to players who
# average many assists while averaging relatively few turnovers per game
list_plot[[4]] <- scatterplot(
  sp_pbox_lba_ast, data.var = c("AVG AST", "AVG TOV"), z.var = "AVG PTS",
  palette = palette_ast_lba, labels = pbox_lba_ast$Player, label_size = 4,
  zoom = c(4, 8, 0, 2.5), title="Average Assists Vs. Turnovers Of LBA Players")

# Restrict the analysis to the 10 LBA players averaging the most assists and/or
# turnovers per game, as well as to players of the team of interest

avg_ast_lba_players_top10 <- pbox_lba_ast %>%
  avg_ast() %>%
  mutate(Player = pbox_lba_ast$Player, .before = 1) %>%
  filter(`AVG AST Ranking` %in% c(1:10))

avg_tov_lba_players_top10 <- pbox_lba_ast %>%
  avg_ast() %>%
  mutate(Player = pbox_lba_ast$Player, .before = 1) %>%
  filter(`AVG TOV Ranking` %in% c(seq(
    max(`AVG TOV Ranking`), max(`AVG TOV Ranking`) - 10, -1)))

avg_ast_tov_team_players <- pbox_lba_ast %>%
  avg_ast() %>%
  mutate(Player = pbox_lba_ast$Player, .before = 1) %>%
  filter(Team == team_analyzed)

# Retain selected statistics
avg_ast_stats <- function(avg_ast_df) {
  avg_ast_df_stats <- avg_ast_df %>%
    select(Player, Team, GP, `AVG PTS`, `AVG AST`, `AVG TOV`, `AST/TO`) %>%
    mutate(across(-c(Player, Team, GP), ~ round(.x, digits = 2))) %>%
  return(avg_ast_df_stats)
}

list_tables[[5]] <- avg_ast_stats(avg_ast_lba_players_top10) %>%
  arrange(desc(`AVG AST`))

list_tables[[6]] <- avg_ast_stats(avg_tov_lba_players_top10) %>%
  arrange(desc(`AVG TOV`))

list_tables[[7]] <- avg_ast_stats(avg_ast_tov_team_players) %>%
  select(-Team) %>%
  arrange(desc(`AVG AST`))

# Optional cleanup
rm(avg_ast_lba_players_top10,avg_ast_tov_team_players,avg_tov_lba_players_top10,
   pbox_lba_ast, sp_pbox_lba_ast, team, team_players, avg_ast, avg_ast_stats)


# SAVE PLOTS AS PNGs, AND TABLES AS CSVs #######################################

# Modify the title of selected barline plots
list_plot[[2]] <- list_plot[[2]] +
  labs(title = paste0(list_plot[[2]]$labels$title, " (Opponents)"))

list_plot[[4]] <- list_plot[[4]] +
  labs(title = paste0(list_plot[[4]]$labels$title,
                      ": Focus On The Best Performing Players"))

# Save plots as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[i], plot = list_plot[[i]], width = 3600,
         height = 1800, units = "px", dpi = 300)
  rm(i)
}

# Save tables as CSVs
for (i in 1:length(list_tables)) {
  write.csv(list_tables[[i]], path_table[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(list_plot, list_tables, path_plot, path_table, team_analyzed,
   team_analyzed_title, teams_faced, teams_toface, palette_ast_lba)
