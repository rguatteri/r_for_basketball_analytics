# This script leverages the BasketballAnalyzeR::inequality() function to conduct
# an inequality analysis on all teams competing in the 2026/2027 Lega Basket
# Serie A (LBA) regular season.

# The BasketballAnalyzeR::inequality() function quantifies inequality by
# computing the Gini coefficient, and graphically represents it by means of the
# Lorenz curve.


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
pbox_team <- pbox_lba %>%
  filter(Team == team_analyzed) %>%
  select(Player, PTS) %>%
  arrange(PTS) %>%
  tail(8) %>%
  mutate(
    CPL = seq(1:8), # Cumulative players' count
    CPTS = cumsum(PTS), # Cumulative scored points' count
    `CPL%` = round((CPL / 8) * 100, 2), # Percentage over total players
    `CPTS%` = round((CPTS / sum(PTS) * 100), 2)) # Percentage over total points

# When taking into account the table created by the code above, the Lorenz curve
# is obtained by joining the points with coordinates given by 'CPL%' (x-axis)
# and 'CPTS%' (y-axis).
plot(pbox_team$`CPL%`, pbox_team$`CPTS%`) +
  lines(pbox_team$`CPL%`, pbox_team$`CPTS%`)


# Analytical Recommendations ###################################################

# It is recommended to include at most 8-9 players in the analysis, so as to
# consider just the fundamental lineups.
# Indeed including players who don't play much inflates inequality without a
# specific interpretative advantage.
# Similarly, comparisons among teams have to be made considering the same number
# of players for all teams.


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
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba.csv")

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

# Compute statistics for all teams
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

# Output: correlation matrix (replace these paths with real ones)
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

# Optional cleanup
rm(obox_lba)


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
# scorers (i.e., scoring the most points overall) over the first nine rounds of
# the 2026/2027 LBA regular season.
ineq_pts <- ineq_lba(pbox_lba, "PTS", "CPTS%", 8)

# Arrange Lorenz curves for all teams in a 4 × 4 grid
list_plot_lorenz[[1]] <- plot_grid(plotlist = ineq_pts$list_plot_ineq, nrow = 4)

# Store LBA team names, the respective Gini coefficients, and their ranking in a
# data frame
list_tables[[1]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_pts$gini_coeff,
  `Scoring Inequality Ranking` = rank(ineq_pts$gini_coeff, ties.method = "min"))

colnames(list_tables[[1]]) <- c("Team", "Gini Index (%)",
                                "Scoring Inequality Ranking")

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


# 1.1 FOCUS ON A SELECTED TEAM  ################################################

team <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")

# Define a function to store average Gini coefficients for the team of interest,
# the teams it already faced, and those yet to face in three distinct vectors
avg_ineq <- function(df) {
  avg_gini_coeff <- c(
    df$`Gini Index (%)`[which(df$Team %in% team_analyzed)],
    round(mean(df$`Gini Index (%)`[which(df$Team %in% teams_faced)]), 2),
    round(mean(df$`Gini Index (%)`[which(df$Team %in% teams_toface)]), 2))
  return(avg_gini_coeff)
}

# Create a data frame storing average Gini coefficients of scoring inequality
list_tables[[2]] <- data.frame(
  Team = team,
  `AVG Scoring Inequality (%)` = avg_ineq(list_tables[[1]]))

colnames(list_tables[[2]]) <- c("Team", "AVG Scoring Inequality (%)")

# The scoring inequality of Pallacanestro Reggiana is lower than the average of
# the teams it faced so far in the season (Gini Index 23.6%), but higher than
# that of the teams it yet has to face (Gini Index ≈ 19.2%).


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
# Average PPG ≈ 91.83

tbox_lba %>%
  filter(!Team %in% cluster_1) %>%
  select(PTS) %>%
  sum() / (nrow(tbox_lba) - length(cluster_1)) / unique(tbox_lba$GP)
# Average PPG ≈ 85.82

# These findings seem to suggest that, on average, teams with lower inequality
# tend to score more points per game.
# Again, this is just a general tendency.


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

# Milano's Gini coefficient is ≈ 14.1%, the lowest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.
list_tables[[3]] <- ineq_focus(pbox_lba, "Milano", "PTS") %>%
  rename(CPTS = CSTAT, `CPTS%` = `CSTAT%`)

# When taking into account only the 8 best players by total points scored, ≈ 48%
# of Milano's total points scored by its eight best scorers (627) were scored
# by four players (namely R.J. Cole with 108, Moses Wright with 106, Jason
# Burnell with 85, and Ousmane Diop with 73).

# Treviso's Gini coefficient is ≈ 34.5%, the highest among all LBA teams.
# Let's investigate the cumulative scoring composition of this team.
list_tables[[4]] <- ineq_focus(pbox_lba, "Treviso", "PTS") %>%
  rename(CPTS = CSTAT, `CPTS%` = `CSTAT%`)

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
rm(ineq_pts, cluster_1)


# 2. REBOUNDING INEQUALITY #####################################################

# Compute the number of total rebounds grabbed by each player and team
pbox_lba_reb <- pbox_lba %>%
  mutate(REB = OREB + DREB, .before = OREB)

tbox_lba_reb <- tbox_lba %>%
  mutate(REB = OREB + DREB, .before = OREB)

# For each LBA team, investigate the inequality of rebounds grabbed by the 8
# best rebounders (i.e., grabbing the most rebounds overall) over the first nine
# rounds of the 2026/2027 LBA regular season.
ineq_reb <- ineq_lba(pbox_lba_reb, "REB", "CREB%")

list_plot_lorenz[[2]] <- plot_grid(plotlist = ineq_reb$list_plot_ineq, nrow = 4)

list_tables[[5]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_reb$gini_coeff,
  `Rebounding Inequality Ranking` = rank(ineq_reb$gini_coeff,ties.method="min"))

colnames(list_tables[[5]]) <- c("Team", "Gini Index (%)",
                                "Rebounding Inequality Ranking")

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

# Verona ([by far] the team with the highest rebounding inequality) is also (by
# far) the team with the highest REB% Off (≈ 40.7%), and the only LBA team with
# REB% > 40%.
# Generally speaking, it seems that teams with higher rebounding inequality grab
# less rebounds (and vice versa), similar to what observed for scoring inequality
# and eFG%.
# However, this "correlation" looks less evident than that between scoring
# inequality and eFG%.
# However, please note this is just a general tendency.


# 2.1 FOCUS ON A SELECTED TEAM #################################################

list_tables[[6]] <- data.frame(
  Team = team,
  `AVG Rebounding Inequality (%)` = avg_ineq(list_tables[[5]]))

colnames(list_tables[[6]]) <- c("Team", "AVG Rebounding Inequality (%)")

# The rebounding inequality of Pallacanestro Reggiana is lower than both the
# average of the teams it faced so far in the season (Gini Index ≈ 24.5%) and
# that of the teams it yet has to face (Gini Index ≈ 21.7%).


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
# Average RPG ≈ 37.33

tbox_lba_reb %>%
  filter(!Team %in% cluster_1) %>%
  select(REB) %>%
  sum() / (nrow(tbox_lba_reb) - length(cluster_1)) / unique(tbox_lba_reb$GP)
# Average RPG ≈ 36.88

# It seems that teams with lower inequality tend to average slightly more
# rebounds per game.
# However, it is worth noting that only four LBA teams have rebounding
# inequality values lower than 20%, making this assumption not robust.


# 2.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST REBOUNDING INEQUALITY #########

# Reggio Emilia (≈ 16%) and Verona (≈ 37%) have the lowest and highest values of
# the Gini coefficient among all LBA teams, respectively.
# Let's investigate the cumulative rebounding composition of these teams.
list_tables[[7]] <- ineq_focus(pbox_lba_reb, "Reggio Emilia", "REB") %>%
  rename(CREB = CSTAT, `CREB%` = `CSTAT%`)

# When taking into account only the 8 best players by total rebounds, ≈ 47%
# of Reggio Emilia's total rebounds grabbed by its eight best rebounders (250)
# were grabbed by four players (namely Derek Ogbeide with 47, JT Thor with 36,
# Luca Severini with 34, and Jaylen Barford with 33).

list_tables[[8]] <- ineq_focus(pbox_lba_reb, "Verona", "REB") %>%
  rename(CREB = CSTAT, `CREB%` = `CSTAT%`)

# When taking into account only the 8 best players by total rebounds, Mike Tobey
# and Andrea Loro grabbed almost half (≈ 47%) of Verona's total rebounds!
# Mike Tobey alone grabbed ≈ 31%!!
# When taking into account RJ Melendez as well, these 3 players grabbed ≈ 62% of
# Verona's total rebounds (301).
# Specifically, Mike Tobey grabbed 94 rebounds, Andrea Loro 48, and RJ Melendez
# 46.

# Optional cleanup
rm(ineq_reb, pbox_lba_reb, tbox_lba_reb, cluster_1)


# 3. ASSIST INEQUALITY  ########################################################

# For each LBA team, investigate the inequality of assists recorded by the 5
# best assist-men (i.e., recording the most assists overall) for the first seven
# rounds of the 2026/2027 LBA regular season.
# For each team, five players are taken into account (instead of eight, as done
# with points and rebounds) because assists are sparser than points and/or
# rebounds.
ineq_ast <- ineq_lba(pbox_lba, "AST", "CAST%", nplayers = 5)

list_plot_lorenz[[3]] <- plot_grid(plotlist = ineq_ast$list_plot_ineq, nrow = 4)

list_tables[[9]] <- data.frame(
  Team = tbox_lba$Team,
  `Gini Index (%)` = ineq_ast$gini_coeff,
  `Assist Inequality Ranking` = rank(ineq_ast$gini_coeff, ties.method = "min"))

colnames(list_tables[[9]]) <- c("Team", "Gini Index (%)",
                                "Assist Inequality Ranking")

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

# Generally speaking, it seems that teams with higher assist inequality record
# lower TO Ratio values, and vice versa.
# However, please note this is just a general tendency.
# As a counter example, Scafati and Trento show the 4th- and 5th-highest assist
# inequality, respectively (Gini Index ≈ 41.5% and ≈ 40.9%, respectively), yet
# they record the 3rd-highest and the highest TO Ratio values, respectively (TO
# Ratio = 19 and ≈ 21.7%, respectively).


# 3.1 FOCUS ON A SELECTED TEAM #################################################

list_tables[[10]] <- data.frame(
  Team = team,
  `AVG Assist Inequality (%)` = avg_ineq(list_tables[[9]]))

colnames(list_tables[[10]]) <- c("Team", "AVG Rebounding Inequality (%)")

# The assist inequality of Pallacanestro Reggiana is lower than both the
# average of the teams it faced so far in the season (Gini Index = 33.9%) and
# that of the teams it yet has to face (Gini Index ≈ 34.9%).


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
# Average APG ≈ 17.91

tbox_lba %>%
  filter(!Team %in% cluster_1) %>%
  select(AST) %>%
  sum() / (nrow(tbox_lba) - length(cluster_1)) / unique(tbox_lba$GP)
# Average APG ≈ 18.58

# It seems that teams with lower inequality tend to average slightly more
# assists per game.
# Again, this is a general tendency.


# 3.3 FOCUS ON TEAMS WITH THE LOWEST AND HIGHEST ASSIST INEQUALITY #############

# Milano (≈ 15%) has the lowest value of the Gini coefficient among all LBA
# teams, while Treviso has the highest (≈ 50%).
# Let's investigate the cumulative assist composition of these teams.
list_tables[[11]] <- ineq_focus(pbox_lba, "Milano", "AST", 5) %>%
  rename(CAST = CSTAT, `CAST%` = `CSTAT%`)

# When taking into account only the 5 best players by total assists, three
# players accounted for ≈ 72% of Milano's 125 assists (namely Darius Thompson
# and Devon Hall with 30 each, and RJ Cole with 29).

list_tables[[12]] <- ineq_focus(pbox_lba, "Trento", "AST", 5) %>%
  rename(CAST = CSTAT, `CAST%` = `CSTAT%`)

# When taking into account only the 5 best players by total assists, Darius
# Brown alone accounted for ≈ 43% (i.e., 55) of Trento's 127 assists!
# When taking into account Quincy Olivari as well (26 assists), these two
# players accounted for ≈ 64%!!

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
  `TO Ratio Off` = ineq_ast_sp$`TO Ratio`)

colnames(corr_ineq) <- c("Team", "SI (%)", "PTS", "eFG% Off", "RI (%)", "REB",
                         "REB% Off", "AI (%)", "AST", "TO Ratio Off")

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

# There seems to be a strong positive correlation (0.54) between scoring
# inequality (SI) and assist inequality (AI).
# Strong positive correlations also exist between total points scored and
# assists (0.86) and eFG% Off and assists (0.89).
# As expected, there are strong positive correlations between total points
# scored and eFG% Off (0.86) and total rebounds and REB% Off (0.56), as well as
# a strong negative correlation between total points scored and TO Ratio Off
# (–0.59).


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
