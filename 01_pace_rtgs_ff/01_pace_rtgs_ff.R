# This script leverages the BasketballAnalyzeR::fourfactors() function to
# compute and graphically represent possessions, pace, Offensive and Defensive
# Ratings (ORtg, DRtg), and Four Factors for all teams competing in the
# 2026/2027 Lega Basket Serie A (LBA) regular season.
# Four Factors include: Effective Field Goal Percentage (eFG%), Turnovers per
# possession (TO Ratio), Rebounding percentages (REB%), and Free Throw Rate
# (FT Rate).
# These statistics are computed according to Kubatko et al., 2007 ("A starting
# point for analyzing basketball statistics").


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)
library(gridExtra)
library(cowplot)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba_full.csv",
                          check.names = FALSE)

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in tables and/or plots' titles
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

# Compute Possessions, Pace, Offensive and Defensive Ratings, and Offensive and
# Defensive Four Factors for all LBA teams.
# The 'lba_FF' object (of class 'fourfactors') contains a data frame where
# each column lists the values of the aforementioned statistics for each team.
lba_FF <- fourfactors(tbox_lba, obox_lba)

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
list_tables_lba <- list()

# Initialize an empty list to store data frames to work on in Section 2
df_list <- list()

# Create a list to store team-level PACE, Ratings, and Four Factors tables
list_tables_team <- list()

# Store all graphs in a list to separately plot each graph.
# 'plot(lba_FF)' plots statistics for the selected teams (i.e., the differences
# between the team and the average of the teams taken into account).
# Four graphs are produced, related to PACE, ORtg and DRtg, Offensive and
# Defensive Four Factors.
list_plot <- plot(lba_FF)

# Create a distinct list to store (Rating) plots focusing on the selected team
list_plot_focus <- list_plot

# Create a distinct list to store (Offensive and Defensive Four Factors) plots
# focusing on the selected team and showing a custom legend
list_plot_legend <- list_plot_focus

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
# Please note that the name of the team of interest must be explicitly written
# out (instead of using 'team_analyzed'), otherwise the palette won't be
# correctly applied.
palette_sel <- c("Reggio Emilia" = "#FF0000",
                 setNames(rep("#000000", length(teams_faced)), teams_faced),
                 setNames(rep("#999999", length(teams_toface)), teams_toface))

# Output: PACE, ORtg/DRtg, Four Factors plots, and related tables, both
# league-wide and focused on the selected team (replace these paths with real
# ones).
path_table_lba <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/01_lba_pace.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/02_lba_rtgs.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/03_lba_off.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/04_lba_dff.csv")

path_table_team <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/05_team_pace.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/06_team_rtgs.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/07_team_off.csv",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/tables_pace_rtgs_ff/08_team_dff.csv")

path_plot <- c(
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/01_pace.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/02_rtgs.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/03_nrtg.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/04_off_lba.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/05_off_focus.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/06_dff_lba.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/07_dff_focus.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/08_off.png",
  "path/to/r_for_basketball_analytics/01_pace_rtgs_ff/plots_pace_rtgs_ff/09_dff.png")


# 1. LEAGUE-WIDE ANALYSIS ######################################################


# 1.1 PACE #####################################################################

# Rank each team based on PACE.Off and PACE.Def
list_tables_lba[[1]] <- lba_FF %>%
  select(Team, PACE.Off, PACE.Def) %>%
  mutate(`PACE Off Ranking` = rank(desc(PACE.Off), ties.method = "min"),
         `PACE Def Ranking` = rank(PACE.Def, ties.method = "min")) %>%
  mutate(PACE.Off = round(PACE.Off, 3)) %>%
  mutate(PACE.Def = round(PACE.Def, 3)) %>%
  relocate(Team, PACE.Off, `PACE Off Ranking`, PACE.Def, `PACE Def Ranking`) %>%
  rename(`PACE Off` = PACE.Off, `PACE Def` = PACE.Def)


# 1.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# Compute the Net Rating (NRtg) for each team, and rank each team based on ORtg,
# DRtg, and NRtg
list_tables_lba[[2]] <- lba_FF %>%
  select(Team, ORtg, DRtg) %>%
  mutate(NRtg = ORtg - DRtg,
         `NRtg Ranking` = rank(desc(NRtg), ties.method = "min"),
         `ORtg Ranking` = rank(desc(ORtg), ties.method = "min"),
         `DRtg Ranking` = rank(DRtg, ties.method = "min"), .after = DRtg) %>%
  relocate(Team, ORtg,`ORtg Ranking`, DRtg,`DRtg Ranking`, NRtg,`NRtg Ranking`)


# 1.3 OFFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Offensive Four Factors.
# Additionally, for each team and Offensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
list_tables_lba[[3]] <- lba_FF %>%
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


# 1.4 DEFENSIVE FOUR FACTORS ###################################################

# Rank each team based on Defensive Four Factors.
# Additionally, for each team and Defensive Factor, compute the difference
# between the team value and the average of all teams analyzed.
list_tables_lba[[4]] <- lba_FF %>%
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

# Save league-wide PACE, ORtg/DRtg, and Four Factors tables as CSVs
for (i in 1:length(list_tables_lba)) {
  write.csv(list_tables_lba[[i]], path_table_lba[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(path_table_lba)


# 2. FOCUS ON A SELECTED TEAM ##################################################

# Filter lba_FF so as to only retain statistics related to the team of interest,
# the teams it already faced, and those yet to face, and store each resulting
# data frame in df_list
df_list[[1]] <- lba_FF %>%
  filter(Team == team_analyzed)

df_list[[2]] <- lba_FF %>%
  filter(Team %in% teams_faced)

df_list[[3]] <- lba_FF %>%
  filter(Team %in% teams_toface)

df_list[[4]] <- lba_FF

team <- c(team_analyzed_title, "Teams Faced", "Teams Yet To Face",
          "League Average")

# Optional cleanup
rm(lba_FF)


# 2.1 PACE #####################################################################

# Define a helper function to compute average PACE values
avg_pace <- function(df, digits = 3) {
  pace_values <- round(c(mean(df$PACE.Off), mean(df$PACE.Def)), digits)
  return(pace_values)
}

# Compute average PACE values for all cases, and store them in a matrix.
# do.call() constructs and executes a function call from a name or a function
# and a list of arguments to be passed to it.
pace <- do.call(rbind, lapply(df_list, avg_pace))

# Organize results as a data frame
list_tables_team[[1]] <- data.frame(
  Team = team,
  `PACE Off` = pace[, 1],
  `PACE Def` = pace[, 2],
  check.names = FALSE)

# Optional cleanup
rm(pace, avg_pace)


# 2.2 OFFENSIVE, DEFENSIVE, AND NET RATINGS ####################################

# Define a helper function to compute average Offensive, Defensive, and Net
# Rating values
avg_rtgs <- function(df, digits = 2) {
  rtg_values <- round(c(mean(df$ORtg), mean(df$DRtg), mean(df$ORtg - df$DRtg)),
                      digits)
  return(rtg_values)
}

# Compute average Offensive, Defensive, and Net Rating values for all cases, and
# store them in a matrix
rtgs <- do.call(rbind, lapply(df_list, avg_rtgs))

# Organize results as a data frame
list_tables_team[[2]] <- data.frame(
  Team = team,
  ORtg = rtgs[, 1],
  DRtg = rtgs[, 2],
  NRtg = rtgs[, 3],
  check.names = FALSE)

# Optional cleanup
rm(rtgs, avg_rtgs)


# 2.3 OFFENSIVE FOUR FACTORS ###################################################

# Define a helper function to compute average Offensive Four Factor values
avg_off <- function(df, digits = 2) {
  off_values <- round(c(mean(df$F1.Off), mean(df$F2.Off), mean(df$F3.Off),
                        mean(df$F4.Off)),
                      digits)
  return(off_values)
}

# Compute average Offensive Four Factor values for all cases, and store them in
# a matrix
off <- do.call(rbind, lapply(df_list, avg_off))

# Organize results as a data frame
list_tables_team[[3]] <- data.frame(
  Team = team,
  `eFG% Off` = off[, 1],
  `TO Ratio Off` = off[, 2],
  `REB% Off` = off[, 3],
  `FT Rate Off` = off[, 4],
  check.names = FALSE)

# Optional cleanup
rm(off, avg_off)


# 2.4 DEFENSIVE FOUR FACTORS ###################################################

# Define a helper function to compute average Defensive Four Factor values
avg_dff <- function(df, digits = 2) {
  dff_values <- round(c(mean(df$F1.Def), mean(df$F2.Def), mean(df$F3.Def),
                        mean(df$F4.Def)),
                      digits)
  return(dff_values)
}

# Compute average Defensive Four Factor values for all cases, and store them in
# a matrix
dff <- do.call(rbind, lapply(df_list, avg_dff))

# Organize results as a data frame
list_tables_team[[4]] <- data.frame(
  Team = team,
  `eFG% Def` = dff[, 1],
  `TO Ratio Def` = dff[, 2],
  `REB% Def` = dff[, 3],
  `FT Rate Def` = dff[, 4],
  check.names = FALSE)

# Save team-level PACE, Rating, and Four Factor tables as CSVs
for (i in 1:4) {
  write.csv(list_tables_team[[i]], path_table_team[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(df_list, dff, list_tables_team, path_table_team, team, avg_dff)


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
nrtg_chart <- ggplot(list_tables_lba[[2]], aes(x = NRtg, y = reorder(Team, NRtg))) +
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

# Store plots to be saved in a list
list_plot_tosave <- list(
  list_plot_focus[[1]], list_plot_focus[[2]], nrtg_chart_focus,
  list_plot[[3]], list_plot_legend[[3]], list_plot[[4]], list_plot_legend[[4]]
)

# Arrange team-level and focus Offensive Four Factor plots, and store them in
# list_plot_tosave
list_plot_tosave[[8]] <- plot_grid(list_plot[[3]],list_plot_legend[[3]],nrow=2)

# Arrange team-level and focus Defensive Four Factor plots, and store them in
# list_plot_tosave
list_plot_tosave[[9]] <- plot_grid(list_plot[[4]],list_plot_legend[[4]],nrow=2)

# Save plots as PNGs
for (i in 1:7) {
  ggsave(filename = path_plot[i], plot = list_plot_tosave[[i]],
         width = 3800, height = 2500, units = "px", dpi = 300)
  rm(i)
}

# Save Offensive and Defensive Four Factor plot arrangements as PNG
for (i in 8:9) {
  ggsave(filename = path_plot[i], plot = list_plot_tosave[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300)
  rm(i)
}

# Optional cleanup
rm(list_tables_lba, list_plot, list_plot_focus, list_plot_legend,
   list_plot_tosave, legend_labels, legend_teams, nrtg_chart, nrtg_chart_focus,
   palette_sel, palette_team, path_plot, team_analyzed, team_analyzed_title,
   teams_faced, teams_toface)
