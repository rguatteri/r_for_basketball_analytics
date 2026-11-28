# This script leverages the BasketballAnalyzeR::fourfactors() function to
# compute and graphically represent possessions, pace, Offensive and Defensive
# Ratings (ORtg, DRtg), and Four Factors for all teams competing in the
# 2026/2027 Lega Basket Serie A (LBA) regular season.
# Four Factors include: Effective Field Goal Percentage (eFG%), Turnovers per
# possession (TO Ratio), Rebounding percentages (REB%), and Free Throw Rate
# (FT Rate).
# These statistics are computed according to Kubatko et al., 2007
# https://vishub.org/officedocs/18024.pdf#page=1.00&gsr=0


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)
library(gridExtra)
library(cowplot)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba.csv")

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in plots' titles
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
# The 'lba_FF' object (of class 'fourfactors') contains a data frame where
# each column lists the values of the aforementioned statistics for each team

# N.B. Renaming columns for the lba_FF object might cause errors when plotting
# statistics.
# I tried renaming lba_FF columns for clarity as follows:
#Store appropriate column names for FF data frames in a character vector
#FF_colnames <- c("Team", "POSS.Off", "POSS.Def", "PACE.Off", "PACE.Def","ORtg",
#                 "DRtg", "eFGp.Off", "TORatio.Off", "REBp.Off", "FTRate.Off",
#                 "eFGp.Def", "TORatio.Def", "REBp.Def", "FTRate.Def")
#Rename columns appropriately
#colnames(lba_FF) <- c(FF_colnames)
# However, when trying to plot statistics, I got the following error message:
#Error in data.frame(Team = rep(Team, 4), Factor = rep(x_lbls, each = nr),  : 
#arguments imply differing number of rows: 24, 0
#In addition: 
#  Warning messages:
#  1: In mean.default(F1.Off) :
#  argument is not numeric or logical: returning NA
#2: In mean.default(F2.Off) :
#  argument is not numeric or logical: returning NA
#3: In mean.default(F3.Off) :
#  argument is not numeric or logical: returning NA
#4: In mean.default(F4.Off) :
#  argument is not numeric or logical: returning NA

# Create a list to store league-wide PACE, Rating, and Four Factor tables
list_FF_lba <- list()

# Create a list to store team-level PACE, Ratings, and Four Factors tables
list_FF_team <- list()

# Store all graphs in a list to separately plot each graph
list_plot <- plot(lba_FF)
# 'plot(lba_FF)' plots statistics for the selected teams (i.e., the differences
# between the team and the average of the teams taken into account).
# Four graphs are produced, related to PACE, ORtg and DRtg, Offensive and
# Defensive Four Factors.
# In the bar plots (Offensive/Defensive Four Factors), the bars represent, for
# each team and each Factor, the difference between the team value and the
# average of all teams analyzed.

# Create a distinct list to store (Rating) plots focusing on the selected team
list_plot_focus <- list_plot

# Create a distinct list to store (Offensive and Defensive Four Factors) plots
# focusing on the selected team and showing a custom legend
list_plot_legend <- list_plot_focus

# Create a list to store visualizations to be saved
list_plot_tosave <- list()

# Define a named character color vector to color each bar of the Four Factors'
# plots based on the identity of the respective team (and the respective jersey
# color).
# In this named character color vector, each name identifies a team, and the
# associated value specifies that team’s color.
# Source: https://www.rpubs.com/mbh/rgbhex
palette_team <- c("BC Roma" = "#DAA520", "Bologna" = "#000000",
                  "Cantù" = "#0000CD", "Maxima Roma" = "#FFC125",
                  "Milano" = "#CD0000", "Napoli" = "#1E90FF",
                  "Reggio Emilia" = "#FFFFFF", "Scafati" = "#FFD700",
                  "Tortona" = "#595959", "Trento" = "#404040",
                  "Treviso" = "#104E8B", "Trieste" = "#FF4040",
                  "Udine" = "#262626", "Varese" = "#FF0000",
                  "Venezia" = "#8B0000", "Verona" = "#FFFF00")

# Define a named character color vector based on the following criteria.
# The name of the team of interest should receive a color of choice (e.g., red).
# The names of the teams already faced by the team of interest so far during the
# 2026/2027 LBA regular season should receive a black color.
# The names of the teams yet to be faced by the team of interest should receive
# a grey color.
palette_sel <- c("Reggio Emilia" = "#FF0000",
                 setNames(rep("#000000", length(teams_faced)), teams_faced),
                 setNames(rep("#999999", length(teams_toface)), teams_toface))

# Output: PACE, ORtg/DRtg, Four Factors plots, and related tables, both
# league-wide and focused on the selected team (replace these paths with real
# ones).
path_FF_lba <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/01_lba_pace.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/02_lba_rtgs.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/03_lba_off.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/04_lba_dff.csv")

path_FF_team <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/05_team_pace.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/06_team_rtgs.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/07_team_off.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/08_team_dff.csv")

path_plot_tosave <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/01_pace_rtgs.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/02_off.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/03_dff.png")

path_plot_tokeep <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/04_pace.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/05_rtgs.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/06_nrtg.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/07_off_lba.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/08_off_focus.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/09_dff_lba.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/10_dff_focus.png")


# 1. LEAGUE-WIDE ANALYSIS ######################################################


# 1.1 PACE #####################################################################

# Rank each team based on PACE.Off and PACE.Def.
# PACE.Off values are ranked in decreasing order (the team having the highest
# PACE.Off value is ranked first, the team having the lowest is ranked last).
# PACE.Def values are ranked in increasing order (the team having the lowest
# PACE.Def value is ranked first, the team having the highest is ranked last).
list_FF_lba[[1]] <- lba_FF %>%
  select(Team, PACE.Off, PACE.Def) %>%
  mutate(`PACE Off Ranking` = rank(desc(PACE.Off), ties.method = "min"),
         `PACE Def Ranking` = rank(PACE.Def, ties.method = "min")) %>%
  mutate(PACE.Off = round(PACE.Off, 3)) %>%
  mutate(PACE.Def = round(PACE.Def, 3)) %>%
  relocate(Team, PACE.Off, `PACE Off Ranking`, PACE.Def, `PACE Def Ranking`) %>%
  rename(`PACE Off` = PACE.Off, `PACE Def` = PACE.Def)

# The fastest-paced team is BC Roma, with PACE Off = 2.
# The same team also holds the highest PACE Def value (≈ 2).
# Most notably, BC Roma plays at a much faster PACE than any other LBA team:
# the second fastest-paced team is Varese, with PACE Off ≈ 1.96 (i.e., playing
# ≈ 0.04 per-minute possessions less than BC Roma) and PACE Def ≈ 1.93.

# The slowest-paced team is Tortona, with PACE Off ≈ 1.83 (i.e., playing ≈ 0.18
# per-minute possessions less than BC Roma).
# The same team also holds the lowest PACE Def value (≈ 1.83).
# Most notably, Tortona plays at a much slower PACE than any other LBA team:
# the second slowest-paced team is Udine, with PACE Off ≈ 1.85 (i.e., playing
# ≈ 0.02 per-minute possessions more than Tortona) and PACE Def ≈ 1.83.

# Milano and Cantù (the third and fourth slowest-paced teams, respectively) also
# play at a considerably slower PACE than other LBA teams (PACE Off ≈ 1.87).

# Reggio Emilia ranks 3rd on PACE Off (≈ 1.94) and 10th on PACE Def (1.93).


# 1.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# Compute the Net Rating (NRtg) for each team, and rank each team based on ORtg,
# DRtg, and NRtg.
# ORtg and NRtg values are ranked in decreasing order (the team having the
# highest value is ranked first, the team having the lowest is ranked last).
# DRtg values are ranked in increasing order (the team having the lowest
# DRtg value is ranked first, the team having the highest is ranked last).
list_FF_lba[[2]] <- lba_FF %>%
  select(Team, ORtg, DRtg) %>%
  mutate(NRtg = ORtg - DRtg,
         `NRtg Ranking` = rank(desc(NRtg), ties.method = "min"),
         `ORtg Ranking` = rank(desc(ORtg), ties.method = "min"),
         `DRtg Ranking` = rank(DRtg, ties.method = "min"), .after = DRtg) %>%
  relocate(Team, ORtg,`ORtg Ranking`, DRtg,`DRtg Ranking`, NRtg,`NRtg Ranking`)

# Best performing teams have high Offensive Rating and relatively low
# Defensive Rating values (i.e., high Net Rating values).

# Bologna has (by far) the best Net Rating among all LBA teams, outscoring its
# opponents by ≈ 15 points over 100 possessions.
# Most notably, Bologna has the highest Offensive Rating among all LBA teams
# (averaging ≈ 125 points over 100 possessions) despite being only the 7th
# fastest-paced team (PACE Off ≈ 1.93), suggesting a good offensive efficiency.
# Additionally, Bologna has the 5th best Defensive Rating among all LBA teams,
# conceding ≈ 110 points over 100 possessions to its opponents.

# Similarly, Milano (the second best performing team in terms of Net Rating,
# outscoring its opponents by ≈ 10 points over 100 possessions) has the 5th
# highest Offensive Rating (averaging ≈ 117 points over 100 possessions) despite
# being the third slowest-paced team.
# Additionally, Milano has the best Defensive Rating among all LBA teams,
# conceding ≈ 108 points over 100 possessions to its opponents.

# The same goes for Napoli (the 5th best performing team in terms of Net Rating,
# outscoring its opponents by ≈ 4 points over 100 possessions), having the third
# highest Offensive Rating (averaging ≈ 121 points over 100 possessions) despite
# being the 5th slowest-paced team (PACE Off ≈ 1.91).
# Most notably, Napoli has the 4th worst Defensive Rating among all LBA teams,
# conceding ≈ 117 points over 100 possessions to its opponents.

# Besides Bologna and Milano, there seems to be a "cluster" of five other teams
# whose Net Rating values are much higher than all other LBA teams.
# These five teams (listed by decreasing values of Net Rating) are Maxima Roma
# (NRtg = 7.4), Trieste (NRtg ≈ 5.7), Napoli (NRtg ≈ 4), Varese (NRtg ≈ 4) and
# Treviso (NRtg ≈ 2.3).

# BC Roma (ranking 8th for Net Rating) is the second best performing team in
# terms of Offensive Rating, averaging ≈ 123 points over 100 possessions.
# However, it is also the worst team in terms of Defensive Rating, conceding
# ≈ 124 points over 100 possessions.

# At the opposite side of the (NRtg) spectrum, Scafati and Cantù are (by far)
# the worst performing teams in terms of Net Rating values among all LBA teams,
# being outscored by their opponents by an average of –9.9 and –17.9 points over
# 100 possessions, respectively).
# These two teams also have the third worst and the worst Offensive Ratings,
# averaging ≈ 107 and ≈ 101 points over 100 possessions, respectively.

# Interestingly, Trento has the second worst Offensive Rating (averaging ≈ 107
# points over 100 possessions), yet it has the second best Defensive Rating
# (conceding 108 points over 100 possessions) and ranks 10th in terms of Net
# Rating (NRtg ≈ –1.8).

# Pallacanestro Reggiana (Reggio Emilia) is the 4th worst performing team in
# terms of both Offensive Rating (ORtg ≈ 107) and Net Rating (NRtg ≈ –4.2),
# while ranking 7th in terms of Defensive Rating (DRtg ≈ 111).
# Being the third fastest-paced team, these data suggest some issues in terms of
# offensive efficiency.


# 1.3 OFFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Offensive Four Factors.
# Additionally, for each team and Offensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
# Values for Factors 1 (i.e., Effective Field Goal Percentage [eFG%]), 3
# (i.e., Rebounding Percentage [REB%]), and 4 (i.e., Free Throw Rate
# [FT Rate]) are ranked in decreasing order (the team having the highest
# value for the selected statistic is ranked first, the team having the lowest
# is ranked last).
# Values for Factor 2 (i.e., Turnovers per Possession [TO Ratio]) are ranked in
# increasing order (the team having the lowest value is ranked first, the team
# having the highest is ranked last).
list_FF_lba[[3]] <- lba_FF %>%
  select(Team, F1.Off, F2.Off, F3.Off, F4.Off) %>%
  mutate(`eFG% Off Ranking` = rank(desc(F1.Off), ties.method = "min"),
         `eFG% Off Diff` = round(F1.Off - mean(F1.Off), 2),
         .after = F1.Off) %>%
  mutate(`TO Ratio Off Ranking` = rank(F2.Off, ties.method = "min"),
         `TO Ratio Off Diff` = round(F2.Off - mean(F2.Off), 2),
         .after = F2.Off) %>%
  mutate(`REB% Off Ranking` = rank(desc(F3.Off), ties.method = "min"),
         `REB% Off Diff` = round(F3.Off - mean(F3.Off), 2),
         .after = F3.Off) %>%
  mutate(`FT Rate Off Ranking` = rank(desc(F4.Off), ties.method = "min"),
         `FT Rate Off Diff` = round(F4.Off - mean(F4.Off), 2),
         .after = F4.Off) %>%
  rename(`eFG% Off` = F1.Off, `TO Ratio Off` = F2.Off, `REB% Off` = F3.Off,
         `FT Rate Off` = F4.Off)

# The three best teams in terms of Offensive Effective Field Goal Percentage
# (eFG% Off) are BC Roma, Napoli, and Bologna (having eFG% Off values of 59.1%,
# ≈ 58.5%, and ≈ 56.9%, respectively).
# This occurrence is consistent with Offensive Rating values, based on which
# these three teams are the best performing teams.
# Plus, being Napoli among the slowest-paced teams, its high ORtg and eFG% Off
# values seem to confirm its good offensive efficiency.
# Overall, teams having high Offensive Rating values tend to rank high in eFG%
# Off values as well.
# The most prominent exceptions are Varese (10th in ORtg, 4th in eFG% Off) and
# Scafati (14th in ORtg, 10th in eFG% Off).

# In terms of Offensive Turnover Ratio (TO Ratio Off), Tortona is the best
# performing team, with TO Ratio Off ≈ 14 (≈ 3 points lower than the league-wide
# average TO Ratio Off).
# On the other hand, Trento is the only team with TO Ratio Off > 20, with TO
# Ratio Off ≈ 21.8 (≈ 4.8 points higher than the league-wide average TO Ratio
# Off).

# In terms of Offensive Rebounding Percentage (REB% Off), Verona is (by far) the
# best performing team, with REB% Off ≈ 40.7% (≈ 7.7% higher than the
# league-wide average REB% Off, and ≈ 4.8% higher than the second best
# performing team, that is Treviso, with REB% Off = 35.9%).
# On the other hand, Tortona and Cantù are the only teams with REB% Off > 30%,
# with REB% Off ≈ 29.4% and ≈ 26.7%, respectively (≈ –3.6% and –6.3% lower than
# the league-wide average REB% Off, respectively).

# In terms of Offensive Free Throw Rate (FT Rate Off), Trieste is the best
# performing team, with FT Rate Off ≈ 31.3 (≈ 4.9 points higher than the
# league-wide average FT Rate Off, and the only team with FT Rate Off > 30).
# On the other hand, BC Roma has the lowest FT Rate Off (≈ 21.6, ≈ 4.8 points
# lower than the league-wide average).

# Pallacanestro Reggiana (Reggio Emilia) ranks:
# 14th in eFG% Off (≈ 50.9%, ≈ 2.6% lower than the league-wide average);
# 10th in TO Ratio Off (≈ 17.6, ≈ 0.7 higher than the league-wide average);
# 13th in REB% Off (≈ 30.7%, ≈ 2.3% lower than the league-wide average);
# 14th in FT Rate Off (≈ 22.8, ≈ 3.6% lower than the league-wide average).


# 1.4 DEFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Defensive Four Factors.
# Additionally, for each team and Defensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
# Values for Factors 1 (i.e., Effective Field Goal Percentage [eFG%]) and 4
# (i.e., Free Throw Rate [FT Rate]) are ranked in increasing order (the team
# having the lowest value for the selected statistic is ranked first, the team
# having the highest is ranked last).
# Values for Factors 2 (i.e., Turnovers per Possession [TO Ratio]) and 3 (i.e.,
# Rebounding Percentage [REB%]) are ranked in decreasing order (the team having
# the highest value is ranked first, the team having the lowest is ranked last).
list_FF_lba[[4]] <- lba_FF %>%
  select(Team, F1.Def, F2.Def, F3.Def, F4.Def) %>%
  mutate(`eFG% Def Ranking` = rank(F1.Def, ties.method = "min"),
         `eFG% Def Diff` = round(F1.Def - mean(F1.Def), 2),
         .after = F1.Def) %>%
  mutate(`TO Ratio Def Ranking` = rank(desc(F2.Def), ties.method = "min"),
         `TO Ratio Def Diff` = round(F2.Def - mean(F2.Def), 2),
         .after = F2.Def) %>%
  mutate(`REB% Def Ranking` = rank(desc(F3.Def), ties.method = "min"),
         `REB% Def Diff` = round(F3.Def - mean(F3.Def), 2),
         .after = F3.Def) %>%
  mutate(`FT Rate Def Ranking` = rank(F4.Def, ties.method = "min"),
         `FT Rate Def Diff` = round(F4.Def - mean(F4.Def), 2),
         .after = F4.Def) %>%
  rename(`eFG% Def` = F1.Def, `TO Ratio Def` = F2.Def, `REB% Def` = F3.Def,
         `FT Rate Def` = F4.Def)

# The two best teams in terms of Defensive Effective Field Goal Percentage
# (eFG% Def) are Trento and Milano (having eFG% Def values of 49.3% and ≈ 49.4%,
# respectively).
# These two teams are the only ones with eFG% Def < 50% among all LBA teams.

# In terms of Defensive Turnover Ratio (TO Ratio Def), Varese is the best
# performing team, with TO Ratio Def = 20.9 (≈ 4 points higher than the
# league-wide average).
# Most notably, Varese is the only team with TO Ratio Def > 20.
# On the other hand, Tortona and Cantù have (by far) the second worst and the
# worst TO Ratio Def values (= 12.9 and ≈ 12.5, respectively, 4 and 4.4 points
# lower than the league-wide average).

# In terms of Defensive Rebounding Percentage (REB% Def), Scafati and Udine are
# (by far) the best performing teams, with REB% Def ≈ 71.9% and ≈ 71.1%,
# respectively (≈ 4.8% and ≈ 4% higher than the league-wide average).
# Most notably, Scafati and Udine are the only two teams with REB% Def > 70%.
# On the other hand, Treviso has the lowest REB% Def of all LBA teams (61.6%,
# ≈ 5.5% lower than the league-wide average).

# In terms of Defensive Free Throw Rate (FT Rate Def), Scafati and Cantù are
# (by far) the best performing team, with FT Rate Def ≈ 18.4 and ≈ 18.5,
# respectively (≈ 8.2 and ≈ 8.1 points lower than the league-wide average).
# Most notably, Scafati and Cantù are the only two teams with FT Rate Def < 20.
# On the other hand, Napoli has (BY FAR) the highest FT Rate Def, with a
# whopping ≈ 43.7 (≈ 17 points higher than the league-wide average).
# Besides Napoli (the only team with FT Rate Def > 40), Reggio Emilia and BC
# Roma are the only teams with FT Rate Def > 30 (≈ 33.6 and ≈ 30.3, respectively,
# ≈ 7 and 3.7 points higher than the league-wide average).

# Pallacanestro Reggiana (Reggio Emilia) ranks:
# 7th in eFG% Def (≈ 52.4%, ≈ 1.1% lower than the league-wide average);
# 3rd in TO Ratio Def (≈ 19.6, ≈ 2.7 higher than the league-wide average);
# 10th in REB% Def (≈ 66.1%, ≈ 1% lower than the league-wide average);
# 15th in FT Rate Def (≈ 33.6, ≈ 7% higher than the league-wide average).

# Save league-wide PACE, ORtg/DRtg, and Four Factors tables as CSVs
for (i in 1:length(list_FF_lba)) {
  write.csv(list_FF_lba[[i]], path_FF_lba[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(path_FF_lba)


# 2. FOCUS ON A SELECTED TEAM ##################################################


# Filter lba_FF so as to only retain statistics related to the team of interest
lba_FF_team <- lba_FF %>%
  filter(Team == team_analyzed)

# Filter lba_FF so as to only retain teams already faced by the team of interest
# during the 2026/2027 LBA regular season so far
lba_FF_faced <- lba_FF %>%
  filter(Team %in% teams_faced)

# Filter lba_FF so as to only retain teams yet to be faced by the team of
# interest during the 2026/2027 LBA regular season
lba_FF_toface <- lba_FF %>%
  filter(Team %in% teams_toface)

team <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")


# 2.1 PACE #####################################################################

# What are the average PACE Off and PACE Def values of the teams already faced
# by the team of interest during the 2026/2027 LBA regular season?
# And what about the teams it yet has to face?

# Store average PACE values for teams already faced by the team of interest in a
# numeric vector
lba_FF_pace_faced_avg <- c(mean(lba_FF_faced$PACE.Off),
                           mean(lba_FF_faced$PACE.Def))
# Average PACE Off = 1.911290 (≈ 1.91)
# Average PACE Def = 1.910212 (≈ 1.91)

# Store average PACE values for teams to be faced by the team of interest in a
# numeric vector
lba_FF_pace_toface_avg <- c(mean(lba_FF_toface$PACE.Off),
                            mean(lba_FF_toface$PACE.Def))
# Average PACE Off = 1.911714 (≈ 1.91)
# Average PACE Def = 1.915454 (≈ 1.92)

list_FF_team[[1]] <- data.frame(
  Team = team,
  `PACE Off` = c(lba_FF_team$PACE.Off, lba_FF_pace_faced_avg[1],
                 lba_FF_pace_toface_avg[1]),
  `PACE Def` = c(lba_FF_team$PACE.Def, lba_FF_pace_faced_avg[2],
                 lba_FF_pace_toface_avg[2])) 

colnames(list_FF_team[[1]]) <- c("Team", "PACE Off", "PACE Def")

# Pallacanestro Reggiana (PACE Off ≈ 1.94, PACE Def = 1.93) seems to play at a
# faster PACE compared to both the teams it already faced and those yet to face.

# Optional cleanup
rm(lba_FF_pace_faced_avg, lba_FF_pace_toface_avg)


# 2.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# What are the average ORtg, DRtg, and NRtg values of the teams already faced
# by the team of interest during the 2026/2027 LBA regular season?
# And what about the teams it yet has to face?

# Store average ORtg, DRtg, and NRtg values for teams already faced by the team
# of interest in a numeric vector
lba_FF_rtgs_faced_avg <- round(
  c(mean(lba_FF_faced$ORtg), mean(lba_FF_faced$DRtg),
    mean(lba_FF_faced$ORtg - lba_FF_faced$DRtg)), 2)
# Average ORtg ≈ 113.40
# Average DRtg ≈ 115.01
# Average NRtg ≈ –1.61

# Store average ORtg, DRtg, and NRtg values for teams to be faced by the team of
# interest in a numeric vector
lba_FF_rtgs_toface_avg <- round(
  c(mean(lba_FF_toface$ORtg), mean(lba_FF_toface$DRtg),
    mean(lba_FF_toface$ORtg - lba_FF_toface$DRtg)), 2)
# Average ORtg ≈ 116.18
# Average DRtg ≈ 113.16
# Average NRtg ≈ 3.02

list_FF_team[[2]] <- data.frame(
  Team = team,
  ORtg = c(lba_FF_team$ORtg, lba_FF_rtgs_faced_avg[1],
           lba_FF_rtgs_toface_avg[1]),
  DRtg = c(lba_FF_team$DRtg, lba_FF_rtgs_faced_avg[2],
           lba_FF_rtgs_toface_avg[2]),
  NRtg = c(lba_FF_team$ORtg - lba_FF_team$DRtg, lba_FF_rtgs_faced_avg[3],
           lba_FF_rtgs_toface_avg[3]))

# All Pallacanestro Reggiana Ratings (ORtg ≈ 107.2, DRtg = 111.4, NRtg ≈ –4.16)
# are lower than the respective average values of both the teams it faced and
# those yet to face.

# Optional cleanup
rm(lba_FF_rtgs_faced_avg, lba_FF_rtgs_toface_avg)


# 2.3 OFFENSIVE FOUR FACTORS ###################################################

# What are the average eFG% Off, TO Ratio Off, REB% Off, and FT Rate Off values
# of the teams already faced by the team of interest during the 2026/2027 LBA
# regular season?
# And what about the teams it yet has to face?

# Store average Offensive Four Factor values for teams already faced by the team
# of interest in a numeric vector
lba_FF_off_faced_avg <- round(
  c(mean(lba_FF_faced$F1.Off), mean(lba_FF_faced$F2.Off),
    mean(lba_FF_faced$F3.Off), mean(lba_FF_faced$F4.Off)), 2)
# Average eFG% Off ≈ 53.15%
# Average TO Ratio Off ≈ 17.28
# Average REB% Off ≈ 33.25
# Average FT Rate Off ≈ 27.46

# Store average Offensive Four Factor values for teams to be faced by the team
# of interest in a numeric vector
lba_FF_off_toface_avg <- round(
  c(mean(lba_FF_toface$F1.Off), mean(lba_FF_toface$F2.Off),
    mean(lba_FF_toface$F3.Off), mean(lba_FF_toface$F4.Off)), 2)
# Average eFG% Off ≈ 54.38%
# Average TO Ratio Off ≈ 16.26
# Average REB% Off ≈ 32.82
# Average FT Rate Off ≈ 25.40

list_FF_team[[3]] <- data.frame(
  Team = team,
  `eFG%` = c(lba_FF_team$F1.Off, lba_FF_off_faced_avg[1],
             lba_FF_off_toface_avg[1]),
  `TO Ratio` = c(lba_FF_team$F2.Off, lba_FF_off_faced_avg[2],
                 lba_FF_off_toface_avg[2]),
  `REB%` = c(lba_FF_team$F3.Off, lba_FF_off_faced_avg[3],
             lba_FF_off_toface_avg[3]),
  `FT Rate` = c(lba_FF_team$F4.Off, lba_FF_off_faced_avg[4],
                lba_FF_off_toface_avg[4]))

colnames(list_FF_team[[3]]) <- c("Team", "eFG% Off", "TO Ratio Off", "REB% Off",
                                 "FT Rate Off")

# All Pallacanestro Reggiana Offensive Four Factor values (eFG% Off ≈ 50.91%,
# TO Ratio Off ≈ 17.59, REB% Off ≈ 30.66%, FT Rate Off ≈ 22.76) are lower than
# the respective average values of both the teams it already faced and those yet
# to face, apart from TO Ratio Off.

# Optional cleanup
rm(lba_FF_off_faced_avg, lba_FF_off_toface_avg)


# 2.4 DEFENSIVE FOUR FACTORS ###################################################

# What are the average eFG% Def, TO Ratio Def, REB% Def, and FT Rate Def values
# of the teams already faced by the team of interest during the 2026/2027 LBA
# regular season?
# And what about the teams it yet has to face?

# Store average Defensive Four Factor values for teams already faced by the team
# of interest in a numeric vector
lba_FF_dff_faced_avg <- round(
  c(mean(lba_FF_faced$F1.Def), mean(lba_FF_faced$F2.Def),
    mean(lba_FF_faced$F3.Def), mean(lba_FF_faced$F4.Def)), 2)
# Average eFG% Def ≈ 53.67%
# Average TO Ratio Def ≈ 16.49
# Average REB% Def ≈ 66.48%
# Average FT Rate Def ≈ 26.11

# Store average Defensive Four Factor values for teams to be faced by the team
# of interest in a numeric vector
lba_FF_dff_toface_avg <- round(
  c(mean(lba_FF_toface$F1.Def), mean(lba_FF_toface$F2.Def),
    mean(lba_FF_toface$F3.Def), mean(lba_FF_toface$F4.Def)), 2)
# Average eFG% Def ≈ 53.46%
# Average TO Ratio Def ≈ 17.12
# Average REB% Def ≈ 68.27%
# Average FT Rate Def ≈ 26.22

list_FF_team[[4]] <- data.frame(
  Team = team,
  `eFG% Def` = c(lba_FF_team$F1.Def, lba_FF_dff_faced_avg[1],
                 lba_FF_dff_toface_avg[1]),
  `TO Ratio Def` = c(lba_FF_team$F2.Def, lba_FF_dff_faced_avg[2],
                     lba_FF_dff_toface_avg[2]),
  `REB% Def` = c(lba_FF_team$F3.Def, lba_FF_dff_faced_avg[3],
                 lba_FF_dff_toface_avg[3]),
  `FT Rate Def` = c(lba_FF_team$F4.Def, lba_FF_dff_faced_avg[4],
                    lba_FF_dff_toface_avg[4]))

colnames(list_FF_team[[4]]) <- c("Team", "eFG% Def", "TO Ratio Def", "REB% Def",
                                 "FT Rate Def")

# All Pallacanestro Reggiana Offensive Four Factor values (eFG% Off ≈ 50.91%,
# TO Ratio Off ≈ 17.59, REB% Off ≈ 30.66%, FT Rate Off ≈ 22.76) are lower than
# the respective average values of both the teams it already faced and those yet
# to face, apart from TO Ratio Off.

# Pallacanestro Reggiana eFG% Def (≈ 52.42%) and REB% Def (≈ 66.14%) are lower
# than the respective average values of both the teams it already faced and
# those yet to face.
# In contrast, Pallacanestro Reggiana TO Ratio Def (≈ 19.57) and FT Rate Def
# (≈ 33.63) are higher than the respective average values of both the teams it
# already faced and those yet to face.

# Save team-level PACE, Rating, and Four Factor tables as CSVs
for (i in 1:4) {
  write.csv(list_FF_team[[i]], path_FF_team[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(lba_FF, lba_FF_faced, lba_FF_team, lba_FF_toface, list_FF_team,
   lba_FF_dff_faced_avg, lba_FF_dff_toface_avg, path_FF_team, team)


# 3. ALTERNATIVE VISUALIZATION OPTIONS #########################################


# 3.1 RATING CHARTS ############################################################

# Apply the custom palette_sel mapping and theme_light() to the PACE and
# ORtg/DRtg plots
for (i in 1:2) {
  list_plot_focus[[i]] <- list_plot_focus[[i]] +
    # Color plotted points accordingly
    aes(colour = Team) +
    # Assign the selected colours and omit the redundant team-name legend
    scale_colour_manual(values = palette_sel, guide = "none") +
    theme_light()
  rm(i)
}

# I initially used the line below (in place of 'aes(colour = Team)' and before
# assigning 'lba_list_plots_focus[[i]]' to itself) to color the text layer only
# (mapping it to Team):
# 'lba_list_plots_focus[[i]]$layers[[2]]$mapping$colour <- aes(colour =
# Team)$colour'
# This command modifies the colour mapping of the second layer (that is,
# geom_text_repel(), per BasketballAnalyzeR's documentation).
# Instead, 'aes(colour = Team)' (sets a plot-level mapping that) colors both the
# text and the points (plus, it is much less convoluted than the aforementioned
# command).

# Plot Net Ratings
nrtg_chart <- ggplot(list_FF_lba[[2]], aes(x = NRtg, y = reorder(Team, NRtg))) +
  geom_vline(xintercept = 0, colour = "#999999") +
  geom_point() +
  labs(title = "NRtg", x = "Net Rating of the Team (NRtg)", y = NULL) +
  theme_light()

# Create labels and entries for a custom three-entry legend for the Net Rating
# plot (which also applies to the PACE and ORtg/DRtg plots), featuring red,
# black, and grey dots.
# The first played opponent represents the black category, and the first
# remaining opponent represents the grey category.
legend_teams <- c(team_analyzed, teams_faced[1], teams_toface[1])
legend_labels <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")

# Use ggplot2::scale_colour_manual() to apply the custom palette_sel mapping and
# legend to the Net Rating plot
nrtg_chart_focus <- nrtg_chart +
  aes(colour = Team) +
  scale_colour_manual(values = palette_sel, breaks = legend_teams,
                      labels = legend_labels, name = "Team") +
  guides(colour = guide_legend(override.aes = list(size = 3, alpha = 1))) +
  theme(legend.key.width = unit(0.45, "cm"),
        legend.key.height = unit(0.45, "cm"))
# In scale_fill_manual(), the 'breaks' argument selects which entries appear in
# the legend, while the 'labels' argument supplies the displayed text.
# In guide_legend(), the 'override.aes' argument controls the legend-key
# appearance; the key dimensions give the swatches a dot layout.

# Optional: plot PACE and ORtg/DRtg focus charts
grid.arrange(grobs = list_plot_focus[1:2], ncol = 1)

# Optional: plot the Net Rating focus chart
print(nrtg_chart_focus)


# 3.2 FOUR FACTOR PLOTS ########################################################

# Apply the custom team-to-color mapping and theme_light() to both Four Factors'
# plots
for (i in 3:4) {
  list_plot[[i]] <- list_plot[[i]] +
    scale_fill_manual(values = palette_team, name = "Team") +
    theme_light()
  rm(i)
}

# Apply the custom palette_sel mapping and three-entry legend to the Offensive
# and Defensive Four Factors graphs
for (i in 3:4) {
  list_plot_legend[[i]] <- list_plot_legend[[i]] +
    scale_fill_manual(values = palette_sel, breaks = legend_teams,
                      labels = legend_labels, name = "Team") +
    guides(fill = guide_legend(override.aes = list(colour = "black"))) +
    theme(legend.key.width = unit(0.45, "cm"),
          legend.key.height = unit(0.45, "cm")) +
    theme_light()
  rm(i)
}

# Optional: plot Offensive and Defensive Four Factors focus graphs
grid.arrange(grobs = list_plot[3:4], ncol = 1)
grid.arrange(grobs = list_plot_legend[3:4], ncol = 1)

# Optional: plot the complete four-panel figure
plot_grid(list_plot_focus[[1]], list_plot_focus[[2]], list_plot_legend[[3]],
          list_plot_legend[[4]], nrow = 2, ncol = 2)

# Optional: plot the complete five-panel figure (non-optimal).
# The "plot" placed on the second row and third column of the grid is set to
# NULL so as to have an empty space in this area.
plot_grid(list_plot_focus[[1]], list_plot_focus[[2]], nrtg_chart_focus,
          list_plot_legend[[3]], list_plot_legend[[4]], NULL, nrow=2, ncol=3)


# 3.3 SAVE PACE, RATING, AND FOUR FACTOR PLOTS AS PNGs #########################

# Arrange PACE and Rating focus plots on a 2 × 2 grid via cowplot::plot_grid().
list_plot_tosave[[1]] <- plot_grid(list_plot_focus[[1]], list_plot_focus[[2]],
                                   nrtg_chart_focus, NULL, nrow = 2)

# Arrange team-level and focus Offensive Four Factor plots
list_plot_tosave[[2]] <- plot_grid(list_plot[[3]],list_plot_legend[[3]],nrow=2)

# Arrange team-level and focus Defensive Four Factor plots
list_plot_tosave[[3]] <- plot_grid(list_plot[[4]],list_plot_legend[[4]],nrow=2)

# Save every visualization as PNG
for (i in 1:length(list_plot_tosave)) {
  ggsave(filename = path_plot_tosave[i], plot = list_plot_tosave[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300)
  rm(i)
}

# Individually store plots to be saved in a distinct list
list_plot_tokeep <- list(
  list_plot_focus[[1]], list_plot_focus[[2]], nrtg_chart_focus,
  list_plot[[3]], list_plot_legend[[3]], list_plot[[4]], list_plot_legend[[4]])

# Save plots individually as PNGs
for (i in 1:length(list_plot_tokeep)) {
  ggsave(filename = path_plot_tokeep[i], plot = list_plot_tokeep[[i]],
         width = 3800, height = 2500, units = "px", dpi = 300)
  rm(i)
}

# Optional cleanup
rm(list_FF_lba, list_plot, list_plot_focus, list_plot_legend, list_plot_tokeep,
   list_plot_tosave, legend_labels, legend_teams, nrtg_chart, nrtg_chart_focus,
   palette_sel, palette_team, path_plot_tokeep, path_plot_tosave, team_analyzed,
   team_analyzed_title, teams_faced, teams_toface)
