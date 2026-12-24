# This script leverages the BasketballAnalyzeR::inequality() function to conduct
# an inequality analysis on all teams competing in the 2026/2027 Lega Basket
# Serie A (LBA) regular season.
# The BasketballAnalyzeR::inequality() function quantifies inequality by
# computing the Gini coefficient, and graphically represents it by means of the
# Lorenz curve.


# Setup ########################################################################

# (Install and) load the required packages
#install.packages("ggnetwork")
#install.packages("ggplotify")
library(BasketballAnalyzeR)
library(dplyr)
library(cowplot)
library(ggnetwork)
library(ggplotify)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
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

# Compute Possessions, PACE, Offensive and Defensive Ratings, and Four Factors
# for all teams
lba_FF <- fourfactors(tbox_lba, obox_lba)

# Initialize an empty list to store Lorenz curves' arrangements
list_plot_lorenz <- list()

# Initialize an empty list to store scatter plots
list_plot_scatter <- list()

# Initialize an empty list to store tables
list_tables <- list()

# Define a custom palette to color-code team labels based on values of selected
# Four Factors
palette_ff <- colorRampPalette(c("#000000", "#FFA500", "#8B0000"))

# Output: Lorenz curves' arrangements (replace these paths with real ones)
path_plot_lorenz <- c(
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/01_ineq_lorenz_pts.png",
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/03_ineq_lorenz_reb.png",
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/05_ineq_lorenz_ast.png")

# Output: scatter plots (replace these paths with real ones)
path_plot_scatter <- c(
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/02_ineq_scatter_pts.png",
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/04_ineq_scatter_reb.png",
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/06_ineq_scatter_ast.png")

# Output: correlation matrix (replace ths path with a real one)
path_cm_ineq <- c(
  "path/to/r_for_basketball_analytics/05_inequality/plots_inequality/07_ineq_corr_matrix.png")

# Output: tables (replace these paths with real ones)
path_table <- c(
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/01_ineq_pts.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/02_ineq_pts_focus.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/03_ineq_pts_min.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/04_ineq_pts_max.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/05_ineq_reb.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/06_ineq_reb_focus.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/07_ineq_reb_min.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/08_ineq_reb_max.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/09_ineq_ast.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/10_ineq_ast_focus.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/11_ineq_ast_min.csv",
  "path/to/r_for_basketball_analytics/05_inequality/tables_inequality/12_ineq_ast_max.csv")


# 1. SCORING INEQUALITY ########################################################

# Define a function to investigate the inequality of selected statistics for a
# selected number of players of each LBA team
ineq_lba <- function(pbox, statistic, y_label, nplayers = 8L) {
  # Store LBA team names in a distinct character vector
  lba_teams <- unique(pbox_lba$Team)
  # Initialize an empty vector to store Gini coefficients
  gini_coeff <- c()
  # Initialize an empty list to store inequality plots
  list_plot_ineq <- list()
  for (i in 1:length(lba_teams)) {
    df = subset(pbox, Team == lba_teams[i])
    ineq <- inequality(df[[statistic]], nplayers = nplayers)
    # 'ineq' is an R object of class 'inequality'
    # 'ineq$Gini' and 'ineq$Lorenz'  contain (in the form of a list) the Gini
    # coefficient value and the cumulative distribution used to plot the Lorenz
    # curve, respectively
    gini_coeff <- c(gini_coeff, ineq$Gini)
    list_plot_ineq[[i]] <- plot(ineq, title = lba_teams[i]) +
      labs(x = "CPL%", y = y_label)
    rm(i, df, ineq)
  }
  list(gini_coeff = gini_coeff, list_plot_ineq = list_plot_ineq)
}

# For each LBA team, investigate the inequality of points scored by the 8 best
# scorers (i.e., scoring the most points overall) over the first 12 rounds of
# the 2026/2027 LBA regular season.
ineq_pts <- ineq_lba(pbox_lba, "PTS", "CPTS%", 8)

# Arrange Lorenz curves for all teams in a 4 × 4 grid
list_plot_lorenz[[1]] <- plot_grid(plotlist = ineq_pts$list_plot_ineq, nrow = 4)

# Store LBA team names, the respective Gini coefficients, and their ranking in a
# data frame
list_tables[[1]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_pts$gini_coeff,
  `Scoring Inequality Ranking` = rank(ineq_pts$gini_coeff, ties.method = "min"),
  check.names = FALSE)

# An interesting further analysis can be carried out by jointly considering the
# Gini coefficients and the total points scored by the teams, along with the
# respective Offensive Effective Field Goal Percentage (eFG% Off)
ineq_pts_sp <- list_tables[[1]] %>%
  select(Team, `Gini Index (%)`, `Scoring Inequality Ranking`) %>%
  mutate(`Total Points` = tbox_lba$PTS,
         `PTS Ranking` = rank(desc(`Total Points`)),
         `eFG%` = lba_FF$F1.Off,
         `eFG% Ranking` = rank(desc(`eFG%`)))

# Create a scatter plot of the Gini coefficient (x-axis) against the points
# scored by a team (y-axis), and color-code team labels based on the respective
# eFG% values
list_plot_scatter[[1]] <- scatterplot(
  ineq_pts_sp, data.var = c("Gini Index (%)", "Total Points"), z.var = "eFG%",
  palette=palette_ff, labels=ineq_pts_sp$Team, repel_labels=TRUE, label_size=4,
  title = "Scoring Inequality vs. Total Points Scored By LBA Teams")


# 1.1 FOCUS ON A SELECTED TEAM  ################################################

team <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face",
          "League Average")

# Define a function to store average Gini coefficients for the team of interest,
# the teams it already faced, those yet to face, and the league-wide average in
# four distinct vectors
avg_ineq <- function(df) {
  avg_gini_coeff <- c(
    df$`Gini Index (%)`[which(df$Team %in% team_analyzed)],
    round(mean(df$`Gini Index (%)`[which(df$Team %in% teams_faced)]), 2),
    round(mean(df$`Gini Index (%)`[which(df$Team %in% teams_toface)]), 2),
    round(mean(df$`Gini Index (%)`), 2))
  return(avg_gini_coeff)
}

# Create a data frame storing average Gini coefficients of scoring inequality
list_tables[[2]] <- data.frame(
  Team = team,
  `AVG Scoring Inequality (%)` = avg_ineq(list_tables[[1]]),
  check.names = FALSE)


# 1.2 HOW DO AVERAGE POINTS PER GAME VARY WITH SCORING INEQUALITY? #############

# Store the names of teams whose Gini coefficient is lower than or equal to 20%
# in a character vector
cluster_1 <- c(
  list_tables[[1]]$Team[which(list_tables[[1]]$`Gini Index (%)` <= 20)])

# Compute the average points scored per game for teams whose Gini coefficient is
# (not) lower than or equal to 20%

tbox_lba %>%
  filter(Team %in% cluster_1) %>%
  select(PTS) %>%
  sum() / length(cluster_1) / unique(tbox_lba$GP)

tbox_lba %>%
  filter(!Team %in% cluster_1) %>%
  select(PTS) %>%
  sum() / (nrow(tbox_lba) - length(cluster_1)) / unique(tbox_lba$GP)


# 1.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST SCORING INEQUALITY ############

# Define a function to investigate the cumulative composition of selected
# statistics for a given team
ineq_focus <- function(df, team, statistic, nplayers = 8L) {
  df_focus <- df %>%
    filter(.data$Team == .env$team) %>%
    select(Player, all_of(statistic)) %>%
    arrange(.data[[statistic]]) %>%
    tail(nplayers) %>%
    mutate(CPL = row_number(),
           CSTAT = cumsum(.data[[statistic]]),
           `CPL%` = round((CPL / n()) * 100, 2),
           `CSTAT%` = round((CSTAT / sum(.data[[statistic]]) * 100), 2))
  return(df_focus)
}

# Milano's Gini coefficient is ≈ 13.3%, the lowest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.
list_tables[[3]] <- ineq_focus(pbox_lba, "Milano", "PTS") %>%
  rename(CPTS = CSTAT, `CPTS%` = `CSTAT%`)

# Trento's Gini coefficient is ≈ 32.3%, the highest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.
list_tables[[4]] <- ineq_focus(pbox_lba, "Trento", "PTS") %>%
  rename(CPTS = CSTAT, `CPTS%` = `CSTAT%`)

# Optional cleanup
rm(ineq_pts, cluster_1)


# 2. REBOUNDING INEQUALITY #####################################################

# Compute the number of total rebounds grabbed by each player and team
pbox_lba_reb <- pbox_lba %>%
  mutate(REB = OREB + DREB, .before = OREB)

tbox_lba_reb <- tbox_lba %>%
  mutate(REB = OREB + DREB, .before = OREB)

# For each LBA team, investigate the inequality of rebounds grabbed by the 8
# best rebounders (i.e., grabbing the most rebounds overall) over the first 12
# rounds of the 2026/2027 LBA regular season
ineq_reb <- ineq_lba(pbox_lba_reb, "REB", "CREB%")

list_plot_lorenz[[2]] <- plot_grid(plotlist = ineq_reb$list_plot_ineq, nrow = 4)

list_tables[[5]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_reb$gini_coeff,
  `Rebounding Inequality Ranking` = rank(ineq_reb$gini_coeff,ties.method="min"),
  check.names = FALSE)

# Jointly consider Gini coefficients and total rebounds grabbed, along with the
# Offensive Rebounding Percentage (REB% Off) of each team
ineq_reb_sp <- list_tables[[5]] %>%
  select(Team, `Gini Index (%)`, `Rebounding Inequality Ranking`) %>%
  mutate(`Total Rebounds` = tbox_lba_reb$REB,
         `REB Ranking` = rank(desc(`Total Rebounds`), ties.method = "min"),
         `REB%` = lba_FF$F3.Off,
         `REB% Ranking` = rank(desc(`REB%`), ties.method = "min"))

# Create a scatter plot of the Gini coefficient (x-axis) against the rebounds
# grabbed by a team (y-axis), and color-code team labels based on the respective
# REB% Off values
list_plot_scatter[[2]] <- scatterplot(
  ineq_reb_sp, data.var = c("Gini Index (%)", "Total Rebounds"), z.var = "REB%",
  palette=palette_ff, labels=ineq_reb_sp$Team, repel_labels=TRUE, label_size=4,
  title = "Rebounding Inequality vs. Total Rebounds Of LBA Teams")


# 2.1 FOCUS ON A SELECTED TEAM #################################################

list_tables[[6]] <- data.frame(
  Team = team,
  `AVG Rebounding Inequality (%)` = avg_ineq(list_tables[[5]]),
  check.names = FALSE)


# 2.2 HOW DO AVERAGE REBOUNDS PER GAME VARY WITH REBOUNDING INEQUALITY? ########

# Store the names of teams whose Gini coefficient is lower than or equal to 20%
# in a character vector
cluster_1 <- c(
  list_tables[[5]]$Team[which(list_tables[[5]]$`Gini Index (%)` <= 20)])

# Compute the average rebounds per game for teams whose Gini coefficient is
# (not) lower than or equal to 20%

tbox_lba_reb %>%
  filter(Team %in% cluster_1) %>%
  select(REB) %>%
  sum() / length(cluster_1) / unique(tbox_lba_reb$GP)

tbox_lba_reb %>%
  filter(!Team %in% cluster_1) %>%
  select(REB) %>%
  sum() / (nrow(tbox_lba_reb) - length(cluster_1)) / unique(tbox_lba_reb$GP)


# 2.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST REBOUNDING INEQUALITY #########

# Milano (≈ 14.4%) and Verona (≈ 31.4%) have the lowest and highest values of
# the Gini coefficient among all LBA teams, respectively.
# Let's investigate the cumulative rebounding composition of these teams.
list_tables[[7]] <- ineq_focus(pbox_lba_reb, "Milano", "REB") %>%
  rename(CREB = CSTAT, `CREB%` = `CSTAT%`)

list_tables[[8]] <- ineq_focus(pbox_lba_reb, "Verona", "REB") %>%
  rename(CREB = CSTAT, `CREB%` = `CSTAT%`)

# Optional cleanup
rm(ineq_reb, pbox_lba_reb, tbox_lba_reb, cluster_1)


# 3. ASSIST INEQUALITY  ########################################################

# For each LBA team, investigate the inequality of assists recorded by the 5
# best assist-men (i.e., recording the most assists overall) for the first 12
# rounds of the 2026/2027 LBA regular season.
# For each team, five players are taken into account (instead of eight, as done
# with points and rebounds) because assists are sparser than points and/or
# rebounds.
ineq_ast <- ineq_lba(pbox_lba, "AST", "CAST%", nplayers = 5)

list_plot_lorenz[[3]] <- plot_grid(plotlist = ineq_ast$list_plot_ineq, nrow = 4)

list_tables[[9]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_ast$gini_coeff,
  `Assist Inequality Ranking` = rank(ineq_ast$gini_coeff, ties.method = "min"),
  check.names = FALSE)

# Jointly consider Gini coefficients and total assists recorded, along with the
# Offensive Turnovers Per Possession (TO Ratio Off) of each team
ineq_ast_sp <- list_tables[[9]] %>%
  select(Team, `Gini Index (%)`, `Assist Inequality Ranking`) %>%
  mutate(`Total Assists` = tbox_lba$AST,
         `AST Ranking` = rank(desc(`Total Assists`), ties.method = "min"),
         `TO Ratio` = lba_FF$F2.Off,
         `TO Ratio Ranking` = rank(desc(`TO Ratio`), ties.method = "min"))

# Create a scatter plot of the Gini coefficient (x-axis) against the assists
# recorded by a team (y-axis), and color-code team labels based on the
# respective TO Ratio Off values
list_plot_scatter[[3]] <- scatterplot(
  ineq_ast_sp, data.var = c("Gini Index (%)","Total Assists"), z.var="TO Ratio",
  palette=palette_ff, labels=ineq_ast_sp$Team, repel_labels=TRUE, label_size=4,
  title = "Assist Inequality vs. Total Assists Of LBA Teams")


# 3.1 FOCUS ON A SELECTED TEAM #################################################

list_tables[[10]] <- data.frame(
  Team = team,
  `AVG Assist Inequality (%)` = avg_ineq(list_tables[[9]]),
  check.names = FALSE)


# 3.2 HOW DO AVERAGE ASSISTS PER GAME VARY WITH ASSIST INEQUALITY? #############

# Store the names of teams whose Gini coefficient is lower than or equal to 30%
# in a character vector.
# A value of 30% is used as a threshold (instead of 20%, as done with points and
# rebounds) because, given that assists are sparser than points and/or rebounds,
# Gini coefficient values are generally higher for the former than the latter.
cluster_1 <- c(
  list_tables[[9]]$Team[which(list_tables[[9]]$`Gini Index (%)` <= 30)])

# Compute the average assists per game for teams whose Gini coefficient is
# (not) lower than or equal to 30%

tbox_lba %>%
  filter(Team %in% cluster_1) %>%
  select(AST) %>%
  sum() / length(cluster_1) / unique(tbox_lba$GP)

tbox_lba %>%
  filter(!Team %in% cluster_1) %>%
  select(AST) %>%
  sum() / (nrow(tbox_lba) - length(cluster_1)) / unique(tbox_lba$GP)


# 3.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST ASSIST INEQUALITY #############

# Milano (≈ 18.5%) has the lowest value of the Gini coefficient among all LBA
# teams, while Treviso has the highest (≈ 51.6%).
# Let's investigate the cumulative assist composition of these teams.
list_tables[[11]] <- ineq_focus(pbox_lba, "Milano", "AST", 5) %>%
  rename(CAST = CSTAT, `CAST%` = `CSTAT%`)

list_tables[[12]] <- ineq_focus(pbox_lba, "Treviso", "AST", 5) %>%
  rename(CAST = CSTAT, `CAST%` = `CSTAT%`)

# Optional cleanup
rm(ineq_ast, lba_FF, cluster_1, team, team_analyzed, team_analyzed_title,
   teams_faced, teams_toface, avg_ineq, ineq_focus, ineq_lba, palette_ff)


# 4. CORRELATION ###############################################################

# Investigate pairwise linear correlation between selected numerical variables.
# An in-depth explanation of correlation is available in 06_pattern.R

corr_ineq <- data.frame(
  Team = ineq_pts_sp$Team,
  `SI (%)` = ineq_pts_sp$`Gini Index (%)`,
  PTS = ineq_pts_sp$`Total Points`,
  `eFG% Off` = ineq_pts_sp$`eFG%`,
  `RI (%)` = ineq_reb_sp$`Gini Index (%)`,
  REB = ineq_reb_sp$`Total Rebounds`,
  `REB% Off` = ineq_reb_sp$`REB%`,
  `AI (%)` = ineq_ast_sp$`Gini Index (%)`,
  AST = ineq_ast_sp$`Total Assists`,
  `TO Ratio Off` = ineq_ast_sp$`TO Ratio`,
  check.names = FALSE)

# Compute pairwise linear correlation between the selected numerical variables.
# The 'threshold' argument sets the correlation cutoff.
# The 'sig.level' argument sets the significance level (default: 0.95).
corrmatrix_ineq <- corranalysis(corr_ineq[, -1], threshold = 0.5)

# Plot a graphical representation of the correlation matrix.
# This requires ggnetwork, a package used to plot network objects with ggplot2,
# and ggplotify, which converts a plot to a 'grob' or a 'ggplot' object so that
# it joins the 'grid' and 'ggplot2' ecosystem.
corrpanels_ineq <- plot(corrmatrix_ineq, horizontal = FALSE)

# Plot the correlation matrix only
cm_ineq <- corrpanels_ineq$corrplot +
  labs(title = "Correlation Matrix Of Selected Inequality-Related Statistics")


# SAVE VISUALIZATIONS AS PNGs, AND TABLES AS CSVs ##############################

# Save Lorenz curves' arrangements as PNGs
for (i in 1:length(list_plot_lorenz)) {
  ggsave(filename = path_plot_lorenz[i], plot = list_plot_lorenz[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300)
  rm(i)
}

# Save scatter plots as PNGs
for (i in 1:length(list_plot_scatter)) {
  ggsave(filename = path_plot_scatter[i], plot = list_plot_scatter[[i]],
         width = 12, height = 6, units = "in", dpi = 300)
  rm(i)
}

# Save the correlation matrix as PNG
ggsave(filename = path_cm_ineq, plot = cm_ineq, width = 12, height = 6,
       units = "in", dpi = 300)

# Save tables as CSVs
for (i in 1:length(list_tables)) {
  write.csv(list_tables[[i]], path_table[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(corr_ineq, corrmatrix_ineq, corrpanels_ineq, ineq_ast_sp, ineq_pts_sp,
   ineq_reb_sp, list_plot_lorenz, list_plot_scatter, list_tables, cm_ineq,
   path_cm_ineq, path_plot_lorenz, path_plot_scatter, path_table)
