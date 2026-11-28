# This script leverages the BasketballAnalyzeR::scatterplot() function to
# investigate the assist performance of all teams competing in the 2026/2027
# Lega Basket Serie A (LBA) regular season by means of scatter plots.


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba.csv")
obox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba_full.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba_full.csv")

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in tables' titles
team_analyzed_title <- "Pallacanestro Reggiana"

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the 2026/2027 LBA regular season
teams_faced <- c("Trento", "Napoli", "Tortona", "Verona", "Cantù", "Treviso",
                 "Venezia", "Varese", "Trieste")
# N.B. Teams must be listed based on the (chronological) order they were faced
# by the analyzed team.

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest
teams_toface <- setdiff(tbox_lba$Team, c(teams_faced, team_analyzed))

# Initialize an empty list to store all plots
list_plot <- list()

# Initialize an empty list to store all tables
list_tables <- list()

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
avg_ast_stats <- function(avg_ast_df, team_tofilter) {
  avg_ast_df_stats <- avg_ast_df %>%
    filter(Team %in% team_tofilter) %>%
    select(`AVG PTS`, `AVG AST`, `AVG TOV`, `AST/TO`) %>%
    summarise(across(everything(), ~ mean(.x, na.rm = TRUE))) %>%
    mutate(across(everything(), ~ round(.x, digits = 2))) %>%
    rename(`AVG AST/TO` = `AST/TO`)
  return(avg_ast_df_stats)
}

list_tables[[1]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_ast_stats(avg_ast_lba, team_analyzed),
        avg_ast_stats(avg_ast_lba, teams_faced),
        avg_ast_stats(avg_ast_lba, teams_toface)))

list_tables[[2]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_ast_stats(avg_ast_lba_opp, team_analyzed),
        avg_ast_stats(avg_ast_lba_opp, teams_faced),
        avg_ast_stats(avg_ast_lba_opp, teams_toface)))

# Pallacanestro Reggiana averages ≈ 17.8 assists (9th league-wide) and ≈ 13.7
# turnovers (6th-most league-wide) per game, with AST/TO ≈ 1.30 (10th).
# Surprisingly, three teams (BC Roma, Bologna, and Napoli) lead the league in
# assists per game, all tied with ≈ 21.2.
# BC Roma and Bologna also lead the league in points scored per game with ≈ 99.9
# and ≈ 97.8, respectively, with Napoli ranking 4th with ≈ 92.4 (trailing
# Trieste's ≈ 93.2).
# Additionally, Bologna averages the 2nd-least turnovers per game with ≈ 11.1
# (only trailing Tortona's ≈ 10.3), recording the highest assist-to-turnover
# ratio league-wide (1.91).
# Instead, BC Roma and Napoli average ≈ 12.6 and 13 turnovers per game,
# respectively, recording AST/TO ≈ 1.69 (2nd-highest) and ≈ 1.63 (5th-highest),
# respectively.
# Trieste also deserves a mention, as it averages ≈ 19.2 assists (5th-highest)
# and ≈ 11.4 turnovers (4th-least league-wide) per game, recording AST/TO ≈ 1.68
# (3rd-highest league-wide).
# Interestingly, Varese averages a fair number of assists per game (≈ 20.3, the
# 4th-most league-wide), yet it records the 2nd-highest turnovers per game
# (≈ 15.6, only leading Trento's ≈ 16.8) and an AST/TO ≈ 1.31.

# As for opponents' statistics, Pallacanestro Reggiana concedes ≈ 16.3 assists
# (3rd-least league-wide, trailing only Udine and Milano with ≈ 16.2 and ≈ 15.8,
# respectively) and forces ≈ 15.1 turnovers per game (2nd-most in the league,
# trailing only Varese's and ≈ 16.3), with an opponents' AST/TO ≈ 1.08 (the
# lowest league-wide), painting a good defensive profile (furthermore, it
# concedes 86 points per game, the 6th-least in the league).
# Napoli is also performing well, conceding only ≈ 16.4 assists (4th-least
# league-wide) and forcing 15 turnovers per game (3rd-most in the league), with
# an opponents' AST/TO ≈ 1.10 (3rd-lowest league-wide, behind Milano's ≈ 1.08
# and Reggio Emilia).
# Interestingly, Udine concedes the 3rd-least assists per game, yet it only
# forces ≈ 12.2 turnovers per game (4th-least league-wide: only Venezia, Cantù,
# and Tortona force less with ≈ 11.3, ≈ 9.7, and ≈ 9.6, respectively).
# Similarly, Venezia the 5th-least assists per game (≈ 17.6), yet it only forces
# the 3rd-least turnovers per game.
# On the other side, Varese concedes the 6th-most assists per game (≈ 18.8, tied
# with Maxima Roma), but it forces the most turnovers per game league-wide.
# The same goes for Treviso, conceding the 3rd-most assists per game (≈ 20.2)
# but forcing ≈ 13.9 turnovers per game (5th-most league-wide).
# Last, BC Roma concedes as many assists per game as it records (≈ 21.2).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[1]]), the team is trailing (i.e., recording less) in every
# statistical category, apart from per-game turnovers (thus committing more).
# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[2]]), the team is leading (i.e., conceding less) in every
# statistical category, apart from per-game turnovers (thus forcing more).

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

# On Round 3 against Tortona, Pallacanestro Reggiana recorded its best
# performance in terms of assists (24) and turnovers (5) and a whopping AST/TO
# ≈ 4.8.
# In terms of assists, its worst performance came on Round 7 against Venezia,
# with 13 assists only.
# Interestingly, the same game marked Pallacanestro Reggiana 2nd-best
# performance in terms of turnovers (8) and AST/TO (≈ 1.63).
# As for turnovers, the worst performance came on Round 1 against Trento (19).
# Strangely, over the last three games, the number of points scored and assists
# recorded kept increasing, but so did that of turnovers, resulting in a
# decreasing AST/TO.

# On Round 8 against Varese, Pallacanestro Reggiana conceded the most points (99,
# tied with Napoli on Round 2) and assists (24) and the 2nd-highest AST/TO
# (≈ 1.41, only behind that conceded on Round 4 against Verona, with ≈ 1.91),
# yet it forced the 3rd-most turnovers (17, tied with Trieste on Rounds 9).
# (that game did feel like Pallacanestro Reggiana's worst game of the season...)
# The best performance came on Round 5 against Cantù, to which it conceded 60
# points (the least season-wide) and 12 assists (2nd-least, only behind Tortona's
# 10 assists on Round 3), forcing 19 turnovers (2nd-most, behind Trento's 21 on
# Round 1) and AST/TO ≈ 0.63 (season-low).
# (that Round 1 game did feel like a whole bunch of mistakes from both sides...)

# Optional cleanup
rm(gbg_ast_opp, gbg_ast_team, obox_team_full, tbox_team_full, gbg_ast)


# 3. PLAYER AVERAGE ASSISTS VS. TURNOVERS + POINTS PER GAME ####################

# Investigate the average scoring, assist and turnover performances of players
# who played at least five games over the 2026/2027 LBA regular season so far
pbox_lba_ast <- pbox_lba %>%
  subset(GP >= 5)

# Highlight players of a selected team (to be provided to the 'subset' argument
# of the scatterplot() function)
team_players <- which(pbox_lba_ast$Team == team_analyzed)

# Select variables to be featured in the scatter plot
attach(pbox_lba_ast)
sp_pbox_lba_ast <- data.frame(AST, TOV, PTS) / GP
colnames(sp_pbox_lba_ast) <- c("AVG AST", "AVG TOV", "AVG PTS")
detach(pbox_lba_ast)

list_plot[[3]] <- scatterplot(sp_pbox_lba_ast, data.var=c("AVG AST", "AVG TOV"),
                              z.var = "AVG PTS", palette = palette_ast_lba,
                              labels = pbox_lba_ast$Player, label_size = 3,
                              subset = team_players, col.subset = "#000080",
                              title =
                                "Average Assists Vs. Turnovers Of LBA Players")

# Zoom into the subset of the Cartesian plane corresponding to players who
# average many assists while averaging relatively few turnovers per game
list_plot[[4]] <- scatterplot(sp_pbox_lba_ast, data.var=c("AVG AST", "AVG TOV"),
                              z.var = "AVG PTS", palette = palette_ast_lba,
                              labels = pbox_lba_ast$Player, label_size = 4,
                              zoom = c(4, 8, 0, 2.5),
                              title =
                                "Average Assists Vs. Turnovers Of LBA Players")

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

# Three out of the 10 best LBA assistmen are among the 10 best scorers
# league-wide as well.
# These players are DeWayne Russel (3rd, ≈ 18.9 PPG), Nico Mannion (7th, ≈ 17.7
# PPG), and Charlie Moore (10th, ≈ 16.6 PPG), with per-game assists of ≈ 5.7
# (10th), ≈ 7.3 (2nd) and 6 (7th, tied with Alessandro Cappelletti),
# respectively.
# Additionally, Colbey Ross (the best assistmen league-wide, averaging ≈ 7.4
# assists per game) and Marcus Carr (3rd-best LBA assistmen, averaging 6.5 APG)
# sit right outside the top-10, being the 11th and 14th best scorer league-wide,
# respectively (averaging ≈ 16.6 and ≈ 15.9 PPG, respectively).

# On the other side, some of the best LBA assistmen average some of the most
# turnovers league-wide as well.
# These players are Charlie Moore (≈ 4.6 TPG, the most league-wide), Darius
# Brown (4 TPG, 3rd-most league-wide), Colbey Ross (≈ 2.7 TPG, 8th-most
# league-wide and tied with Federico Zampini), and Nico Mannion (≈ 2.6 TPG,
# 9th-most league-wide and tied with Alessandro Cappelletti).

# Speedy Smith leads Pallacanestro Reggiana in assists per game with 6.2 (5th
# league-wide).
# Additionally, he averages the least turnovers per game (0.8) among the 10 best
# LBA assistmen, and the 2nd-least among Pallacanestro Reggiana players who
# played at least five games so far in the season (tied with Tomas Woldetensae
# and trailing only Riccardo Visconti's ≈ 0.6).

# Optional cleanup
rm(avg_ast_lba_players_top10,avg_ast_tov_team_players,avg_tov_lba_players_top10,
   pbox_lba_ast, sp_pbox_lba_ast, team_players, avg_ast, avg_ast_stats)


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
