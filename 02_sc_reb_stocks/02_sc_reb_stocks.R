# This script leverages the BasketballAnalyzeR::barline() function to compute
# and graphically represent meaningful compositions for all teams competing in
# the 2026/2027 Lega Basket Serie A (LBA) regular season.
# Specifically, the analysis conducted here focuses on scoring, rebounding, and
# steals and blocks (the latter two's composition is sometimes referred to as
# "stocks").


# Note on BasketballAnalyzeR::barline() ########################################

# BasketballAnalyzeR::barline() can be particularly useful when the bars
# describe a MEANINGFUL COMPOSITION (via the default 'position.bars = "stack"').
# For instance, scoring components (e.g., [2 × P2M] + [3 × P3M] + [FTM]) do add
# meaningfully to PTS.
# As a counter example, stacked shooting percentages do not provide a meaningful
# total, given that it can easily exceed 100%.
# Stacked STL, BLK, and DREB bars are less problematic mathematically, since
# they are all event counts, but their sum is not a recognised measure of
# defensive performance (however, STL's and BLK's–sometimes referred to as
# "stocks"–is).
# Plus, defensive rebounds will tend to dominate other bars' height.

# Additionally, when using side-by-side bars (via 'position.bars = "dodge"'),
# the source code replaces zero-valued bars with a small positive value.
# To verify this behavior, run the code below.
#pbox_reggio <- subset(pbox_lba, Team == "Reggio Emilia" & MIN >= 100)
#barline(data = pbox_reggio, id = "Player", bars = c("P2p", "P3p", "FTp"),
#        line = "PTS", order.by = "MIN", labels.bars = c("2P%", "3P%", "FT%"),
#        position.bars = "dodge",
#        title = "Pallacanestro Reggiana: Player-Level Shooting Percentages")
# 3P% bars for Jaime Echenique and Derek Ogbeide do display a small positive
# value, even though both players didn't even attempt a three-point shot.


# Note on the visualization approach ###########################################

# Equal-height bars might be more useful than different-height's to investigate
# compositions.
# Even though e.g., (average) points scored by teams could be inferred by
# inspecting bars' height, league-wide percentage figure makes differences in
# (average) two-point, three-point, and free-throw contributions easier to
# inspect without also comparing different total bar heights.
# Plus, sorting bars by e.g., (AVG) PTS still adds value, given that it makes
# the scoring hierarchy immediately readable rather than requiring the reader
# to reconstruct it.
# Instead, sorting bars by another variable (e.g., ORtg) is more demanding
# because the reader must simultaneously interpret composition, the (eFG%) line,
# and an ORtg ranking (whose actual values are not displayed).

# N.B. I verified that when visualized by means of barline plots, (Percentage)
# Scoring Composition is visually identical to the Average (Percentage) Scoring
# Composition.
# That said, I feel Average Scoring is more commonly used than Absolute Scoring,
# hence why I'm using the former for this analysis

# (OLD COMMENT)
# Given that I'm sorting this barline plot's bars (avg_sc_team) by (decreasing)
# points scored, I could (in principle) sort league-wide barline plots' bars by
# (decreasing) points scored as well.
# (However, given that I have team-level ORtg information, I think this is worth
# including in team-level, league-wide barline plots.)
# Plus, in the latter barline plots, points scored by teams can be inferred by
# inspecting bars' height (however, this makes the plot more challenging to
# interpret).

# Someone reading this note and seeing my barline plots (having different-height
# bars) could reasonably ask me: "Then, why didn't you use equal-height bars?"
# Consequently, this note might not be worth including in my final project.


# Setup ########################################################################

# Load the required packages
library(BasketballAnalyzeR)
library(dplyr)
library(gridExtra)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba.csv")
obox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/obox_lba_full.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/pbox_lba.csv")
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba.csv")
tbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tbox_lba_full.csv")

# Define a character vector storing the name of the team of interest
team_analyzed <- "Reggio Emilia"

# One can also define an alternative team name (other than that stored in
# team_analyzed) to be featured in plots' titles
team_analyzed_title <- "Pallacanestro Reggiana"

# Define a character vector storing the names of the teams already faced by the
# team of interest so far during the season.
teams_faced <- c("Trento", "Napoli", "Tortona", "Verona", "Cantù", "Treviso",
                 "Venezia", "Varese", "Trieste")
# N.B. Teams must be listed based on the (chronological) order they were faced
# by the analyzed team.

# Define a character vector storing the names of the teams yet to be faced by
# the team of interest so far during the season.
teams_toface <- setdiff(tbox_lba$Team, c(team_analyzed, teams_faced))

# Initialize an empty list to store all plots
list_plot <- list()

# Initialize an empty list to store all tables
list_tables <- list()

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average scoring composition.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.
palette_sc_lba_sel <- c("AVG FTS | Analyzed" = "#F4A3A3",
                        "AVG P3S | Analyzed" = "#8B0000",
                        "AVG P2S | Analyzed" = "#FF0000",
                        "AVG FTS | Faced" = "#737373",
                        "AVG P3S | Faced" = "#000000",
                        "AVG P2S | Faced" = "#404040",
                        "AVG FTS | To face" = "#E5E5E5",
                        "AVG P3S | To face" = "#A6A6A6",
                        "AVG P2S | To face" = "#CCCCCC")

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game scoring composition of the analyzed team
palette_sc_team_gbg <- c(FTM = "#F4A3A3", P3S = "#8B0000", P2S = "#FF0000")

# Create a custom palette to be used for the barline plot visualizing the
# scoring composition of the 10 best LBA players by per-game points
palette_sc_players_lba <- c(`AVG FTS` = "#737373", `AVG P3S` = "#000000",
                            `AVG P2S` = "#404040")

# Create a custom palette to be used for the barline plot visualizing team-level
# scoring compositions
palette_sc_players_team <- c(`AVG FTS` = "#F4A3A3", `AVG P3S` = "#8B0000",
                             `AVG P2S` = "#FF0000")

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average rebounding composition.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.
palette_reb_lba_sel <- c("AVG OREB | Analyzed" = "#8B0000",
                         "AVG DREB | Analyzed" = "#FF0000",
                         "AVG OREB | Faced" = "#000000",
                         "AVG DREB | Faced" = "#737373",
                         "AVG OREB | To face" = "#A6A6A6",
                         "AVG DREB | To face" = "#E5E5E5")

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game rebounding composition of the analyzed team
palette_reb_team_gbg <- c(OREB = "#8B0000", DREB = "#FF0000")

# Create a custom palette to be used for the barline plot visualizing the
# rebounding composition of the 10 best LBA players by per-game rebounds
palette_reb_players_lba <- c(`AVG OREB` = "#000000", `AVG DREB` = "#737373")

# Create a custom palette to be used for the barline plot visualizing team-level
# rebounding compositions
palette_reb_players_team <- c(`AVG OREB` = "#8B0000", `AVG DREB` = "#FF0000")

# Create a custom palette to be used for the barline plot visualizing the
# league-wide average stocks.
# This palette applies a red-based scale to the bar related to the team of
# interest, a dark-grey-based scale to those related to the teams it already
# faced, and a light-grey-based scale to those related to the teams it still
# has to face.
palette_stocks_lba_sel <- c("AVG BLK | Analyzed" = "#8B0000",
                            "AVG STL | Analyzed" = "#FF0000",
                            "AVG BLK | Faced" = "#000000",
                            "AVG STL | Faced" = "#737373",
                            "AVG BLK | To face" = "#A6A6A6",
                            "AVG STL | To face" = "#E5E5E5")

# Create a custom palette to be used for the barline plot visualizing the
# game-by-game stocks of the analyzed team
palette_stocks_team_gbg <- c(BLK = "#8B0000", STL = "#FF0000")

# Create a custom palette to be used for the barline plot visualizing the
# rebounding composition of the 10 best LBA players by per-game rebounds
palette_stocks_players_lba <- c(`AVG BLK` = "#000000", `AVG STL` = "#737373")

# Create a custom palette to be used for the barline plot visualizing team-level
# stocks
palette_stocks_players_team <- c(`AVG BLK` = "#8B0000", `AVG STL` = "#FF0000")

# Output: barline plots.
# Replace these paths with real ones.
path_plot <- c(
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/01_avg_sc_lba.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/02_avg_sc_lba_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/03_gbg_sc_team.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/04_gbg_sc_team_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/05_avg_sc_lba_players_top10.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/06_avg_sc_team_players.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/07_avg_reb_lba.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/08_avg_reb_lba_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/09_gbg_reb_team.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/10_gbg_reb_team_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/11_avg_reb_lba_players_top10.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/12_avg_reb_team_players.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/13_avg_stocks_lba.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/14_avg_stocks_lba_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/15_gbg_stocks_team.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/16_gbg_stocks_team_opp.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/17_avg_stocks_lba_players_top10.png",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/plots_sc_reb_stocks/18_avg_stocks_team.png")

# Output: tables.
# Replace these paths with real ones.
path_table <- c(
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/01_avg_sc_lba_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/02_avg_sc_lba_opp_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/03_gbg_sc_team.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/04_gbg_sc_opp.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/05_avg_sc_lba_players_top10.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/06_avg_sc_team.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/07_avg_reb_lba_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/08_avg_reb_lba_opp_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/09_gbg_reb_team.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/10_gbg_reb_opp.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/11_avg_reb_lba_players_top10.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/12_avg_reb_team.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/13_avg_stocks_lba_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/14_avg_stocks_lba_opp_focus.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/15_gbg_stocks_team.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/16_gbg_stocks_opp.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/17_avg_stocks_lba_players_top10.csv",
  "path/to/r_for_basketball_analytics/02_sc_reb_stocks/tables_sc_reb_stocks/18_avg_stocks_team.csv")


# 1. SCORING COMPOSITION ANALYSIS ##############################################

# Investigating scoring composition might provide information on which is the
# main point source of a given team and/or player.
# Similar insights might be provided by percentage scoring composition (i.e.,
# the percentage of 2-point, 3-point, and free-throw scoring over total points
# scored).
# Most notably, when percentage scoring composition is visualized by means of
# barline plots, the latter's bars all have the same height (on the other hand,
# such plots lack information on the actual points scored by a given team and/or
# player).
# Furthermore, the analysis of (percentage) scoring composition can be combined
# with that of PACE, ORtg/DRtg, and/or Four Factors.

# Absolute scoring composition answers “How much scoring came from each source?”
# Percentage scoring composition answers “How is this team’s or player’s scoring
# distributed?”


# 1.1 AVERAGE SCORING COMPOSITION ANALYSIS OF LBA TEAMS ########################

# Define a function to compute and rank the average scoring composition for
# all teams and their opponents; also include eFG%-related information
avg_sc <- function(box_lba) {
  avg_sc_df <- box_lba %>%
    select(Team, GP, PTS, P2M, P2A, P2p, P3M, P3A, P3p, FTM, FTA, FTp) %>%
    mutate(`AVG PTS` = (PTS / GP),
           `AVG PTS Ranking` = rank(desc(`AVG PTS`), ties.method = "min"),
           `AVG P2S` = (P2M * 2) / GP,
           `AVG P2S Ranking` = rank(desc(`AVG P2S`), ties.method = "min"),
           `AVG P2A` = P2A / GP,
           `AVG P2A Ranking` = rank(desc(`AVG P2A`), ties.method = "min"),
           `P2% Ranking` = rank(desc(P2p), ties.method = "min"),
           `AVG P3S` = (P3M * 3) / GP,
           `AVG P3S Ranking` = rank(desc(`AVG P3S`), ties.method = "min"),
           `AVG P3A` = P3A / GP,
           `AVG P3A Ranking` = rank(desc(`AVG P3A`), ties.method = "min"),
           `P3% Ranking` = rank(desc(P3p), ties.method = "min"),
           `AVG FTS` = FTM / GP,
           `AVG FTS Ranking` = rank(desc(`AVG FTS`), ties.method = "min"),
           `AVG FTA` = FTA / GP,
           `AVG FTA Ranking` = rank(desc(`AVG FTA`), ties.method = "min"),
           `FT% Ranking` = rank(desc(FTp), ties.method = "min"),
           `eFG%` = ((P2M + (P3M * 1.5)) / (P2A + P3A)) * 100,
           `eFG% Ranking` = rank(desc(`eFG%`), ties.method = "min")) %>%
    rename(`P2%` = P2p, `P3%` = P3p, `FT%` = FTp) %>%
    relocate(`AVG PTS`, `AVG PTS Ranking`, .after = PTS) %>%
    relocate(`AVG P2S`, `AVG P2S Ranking`, .after = P2M) %>%
    relocate(`AVG P2A`, `AVG P2A Ranking`, .after = P2A) %>%
    relocate(`P2% Ranking`, .after = `P2%`) %>%
    relocate(`AVG P3S`, `AVG P3S Ranking`, .after = P3M) %>%
    relocate(`AVG P3A`, `AVG P3A Ranking`, .after = P3A) %>%
    relocate(`P3% Ranking`, .after = `P3%`) %>%
    relocate(`AVG FTS`, `AVG FTS Ranking`, .after = FTM) %>%
    relocate(`AVG FTA`, `AVG FTA Ranking`, .after = FTA) %>%
    relocate(`FT% Ranking`, .after = `FT%`)
  return(avg_sc_df)
}

avg_sc_lba <- avg_sc(tbox_lba)

avg_sc_lba_opp <- avg_sc(obox_lba)

# Define a function to create a barline plot of the average scoring composition
# for all teams and their opponents, highlighting the team of interest, the
# teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average points scored.
# The gray line indicates the eFG% of each team (whose scale is on the right
# vertical axis).
barline_avg_sc <- function(avg_sc_df) {
  barline(data=avg_sc_df, id="Team", bars = c("AVG FTS", "AVG P3S", "AVG P2S"),
          line = "eFG%", order.by = "AVG PTS",
          title = "Average Scoring Composition of LBA Teams") +
    # This aes() call overrides the default color mapping.
    # case_when() keeps the analysed team separate from both opponent categories
    # interaction() produces names matching the palette (e.g.,"AVG FTS | Faced")
    aes(fill=interaction(Variables, case_when(ID == team_analyzed ~ "Analyzed",
                                                ID %in% teams_faced ~ "Faced",
                                                TRUE ~ "To face"), sep = " | "),
        group = Variables) +
    scale_fill_manual(
      values = palette_sc_lba_sel, breaks = names(palette_sc_lba_sel),
      labels = c(paste0(team_analyzed_title, ": Free Throws"),
                 paste0(team_analyzed_title, ": 3-Pointers"),
                 paste0(team_analyzed_title, ": 2-Pointers"),
                 "Teams Faced: Free Throws", "Teams Faced: 3-Pointers",
                 "Teams Faced: 2-Pointers", "Teams Yet To Face: Free Throws",
                 "Teams Yet To Face: 3-Pointers","Teams Yet To Face: 2-Pointers"
                 ), name = "Average Points Scored From") +
    guides(x = guide_axis(angle = 45),
           y = guide_axis(title = "Average Points Scored"),
           fill = guide_legend(ncol = 3, byrow = TRUE))
}

list_plot[[1]] <- barline_avg_sc(avg_sc_lba)

list_plot[[2]] <- barline_avg_sc(avg_sc_lba_opp)

# N.B. The source code of BasketballAnalyzeR::barline() explicitly sets the name
# of the y-axis to "Variables" (via 'scale_y_continuous(name = "Variables")').
# Consequently, using e.g., 'labs(y = "Average Points Scored")' (as I initially
# did) does not override that explicitly assigned scale name.
# To address this issue and assign a more meaningful label to the y-axis, one
# can specify the axis title via guides().

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced
avg_sc_stats <- function(avg_sc_df, team_tofilter) {
  avg_sc_df_stats <- avg_sc_df %>%
    filter(Team %in% team_tofilter) %>%
    select(`AVG PTS`, `AVG P2S`, `AVG P2A`, `P2%`, `AVG P3S`, `AVG P3A`, `P3%`,
           `AVG FTS`, `AVG FTA`, `FT%`, `eFG%`) %>%
    summarise(across(everything(), ~ mean(.x, na.rm = TRUE))) %>%
    mutate(across(everything(), ~ round(.x, digits = 2)))
  return(avg_sc_df_stats)
}

list_tables[[1]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_sc_stats(avg_sc_lba, team_analyzed),
        avg_sc_stats(avg_sc_lba, teams_faced),
        avg_sc_stats(avg_sc_lba, teams_toface)))

list_tables[[2]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_sc_stats(avg_sc_lba_opp, team_analyzed),
        avg_sc_stats(avg_sc_lba_opp, teams_faced),
        avg_sc_stats(avg_sc_lba_opp, teams_toface)))

# Pallacanestro Reggiana scores ≈ 83.3 points per game, ranking 12th league-wide.
# On average, ≈ 39.8 of these ≈ 83.3 points per game come from 2-pointers (11th
# league-wide), ≈ 28.3 come from 3-pointers (8th league-wide), and ≈ 15.2 from
# free throws (third-worst league wide and leading only Scafati and Udine, both
# averaging ≈ 14.8 points from free throws).
# It is worth noting that on average, Pallacanestro Reggiana attempts 30 threes
# per game (6th league-wide), yet it only shoots with ≈ 31.5% from the 3-point
# line (second-worst league-wide and leading only Udine, which is shooting with
# ≈ 29.3% from the 3-point line).
# Additionally, it only averages ≈ 21.6 free throw attempts per game
# (fourth-worst league-wide, tied with Napoli and leading only BC Roma and Udine
# with ≈ 19.2 and 18.9, respectively), converting them with FT% ≈ 70.6%
# (third-worst league-wide and leading only Varese and Scafati, shooting with
# ≈ 70.5% and 65.5%, respectively, from the free throw line).
# Overall, Pallacanestro Reggiana shoots with an eFG% ≈ 50.9% (third-worst
# league-wide and leading only Udine and Cantù, which are shooting with eFG% ≈ 
# 49.3% and ≈ 49.2%, respectively).

# A peculiar situation involves Treviso, averaging ≈ 90.8 points per game (5th
# league-wide).
# Treviso scores from and shoots the most 2-pointers among all LBA teams (AVG
# P2S ≈ 47.8, tied with Bologna; AVG P2A ≈ 44.9), while scoring the less
# 3-pointers league-wide (≈ 22.7) and leading only Scafati in terms of average
# 3-pointers attempted (≈ 23.4).
# Additionally, ranks second in average points scored from free throws (≈ 20.3,
# trailing only Trieste) and first in average free throws attempted (≈ 28.3).

# Pallacanestro Reggiana concedes = 86 points per game, therefore being the 6th
# best defense league-wide in terms of this statistic.
# On average, ≈ 33.8 of these 86 points per game come from 2-pointers (the
# second-least league-wide, trailing only Napoli's ≈ 33.1), ≈ 31.3 come from
# 3-pointers (the fourth-most league-wide, only behind Tortona, Scafati, and BC
# Roma, allowing ≈ 31.7, ≈ 33.3, and 37, respectively), and ≈ 20.9 from free
# throws (the third-most league-wide, tied with BC Roma and only behind Napoli,
# conceding ≈ 25.2).
# Most notably, Pallacanestro Reggiana concedes the second-least 2-point
# attempts per game, with ≈ 31.4 (only Napoli allows less, with ≈ 30.2).
# On the other hand, it allows its opponents the third-most 3-point attempts per
# game (≈ 30.7; only BC Roma and Treviso concede most, with ≈ 30.9 and 32.8,
# respectively), as well as the third-most free throw attempts per game (≈ 27.2;
# only BC Roma and Napoli concede most, with ≈ 27.9 and ≈ 31.3, respectively),
# and the third-highest free-throw percentage (≈ 76.7%; only Maxima Roma and
# Napoli concede the most, with ≈ 80.3% and ≈ 80.5%, respectively).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[1]]), the team is trailing in every statistical category, apart
# from per-game 3-point attempts.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[2]]), the team is leading in every statistical category, apart
# from average points scored and attempted from 3-pointers attempts and
# free-throw-related statistics.

# Optional cleanup
rm(avg_sc_lba, avg_sc_lba_opp, palette_sc_lba_sel, avg_sc_stats, barline_avg_sc)


# 1.2 GAME-BY-GAME SCORING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ######

# Compute the game-by-game scoring composition of both the team of interest and
# its opponents for all games played by the team of interest during the
# 2026/2027 LBA regular season so far

tbox_team_full <- tbox_lba_full %>%
  subset(Team == team_analyzed) %>%
  rename(P2M = FG2M, P2A = FG2A, P2p = `FG2%`, P3p = `P3%`, FTp = `FT%`) %>%
  mutate(GP = 1L, .before = 1)

obox_team_full <- obox_lba_full %>%
  subset(Team == team_analyzed) %>%
  select(-c(PTS, P3M, P3A, `P3%`, FTM, FTA, `FT%`)) %>%
  rename(PTS = OppPTS, P2M = OppP2M, P2A = OppP2A, P2p = OppP2p, P3M = OppP3M,
         P3A = OppP3A, P3p = OppP3p, FTM = OppFTM, FTA = OppFTA, FTp=OppFTp) %>%
  mutate(GP = 1L, .before = 1)

gbg_sc <- function(box_team_full) {
  gbg_sc_df <- box_team_full %>%
    avg_sc() %>%
    mutate(Opponent = paste(tbox_team_full$Round, teams_faced, sep = " - "),
           `eFG%` = round(`eFG%`, 1)) %>%
    select(-c(Team, GP, `AVG PTS`, `AVG PTS Ranking`, `AVG P2A`, `AVG P3A`,
              `AVG FTS`, `AVG FTA`)) %>%
    rename(P2S = `AVG P2S`, `P2S Ranking` = `AVG P2S Ranking`,
           `P2A Ranking` = `AVG P2A Ranking`, P3S = `AVG P3S`,
           `P3S Ranking` = `AVG P3S Ranking`, `P3A Ranking` = `AVG P3A Ranking`,
           `FTS Ranking`=`AVG FTS Ranking`, `FTA Ranking`=`AVG FTA Ranking`) %>%
    relocate(Opponent, .before = 1)
  return(gbg_sc_df)
}

gbg_sc_team <- gbg_sc(tbox_team_full)

gbg_sc_opp <- gbg_sc(obox_team_full)

# Define a function to create a barline plot of the scoring composition of both
# the team of interest and its opponents for all games played by the team of
# interest during the 2026/2027 LBA regular season
barline_gbg_sc <- function(gbg_sc_df) {
  barline(data = gbg_sc_df, id = "Opponent", bars = c("FTM", "P3S", "P2S"),
          line = "eFG%", order.by = "Opponent", decreasing = FALSE,
          title = paste0("Game-By-Game Scoring Composition of ",
                         team_analyzed_title)) +
    scale_fill_manual(values = palette_sc_team_gbg,
                      breaks = c("FTM", "P3S", "P2S"),
                      labels = c("Free throws", "3-pointers", "2-pointers"),
                      name = "Points Scored From") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title = "Points Scored"))
}

list_plot[[3]] <- barline_gbg_sc(gbg_sc_team)

list_plot[[4]] <- barline_gbg_sc(gbg_sc_opp)

# Retain selected statistics for the team of interest and the teams it faced
list_tables[[3]] <- gbg_sc_team %>%
  select(Opponent, PTS, P2S, P2A, `P2%`, P3S, P3A, `P3%`, FTM, FTA,`FT%`,`eFG%`)

list_tables[[4]] <- gbg_sc_opp %>%
  select(Opponent, PTS, P2S, P2A, `P2%`, P3S, P3A, `P3%`, FTM, FTA,`FT%`,`eFG%`)

# Interestingly, the two best offensive shooting performances of Pallacanestro
# Reggiana in terms of eFG% (≈ 58.1% on Round 8 and ≈ 61.4% on Round 9, against
# Varese and Trieste, respectively) came right after the two worst ones (≈ 35.4%
# on Round 6 and ≈ 45.8% on Round 7, against Treviso and Venezia, respectively).
# These four performances were indeed accompanied by an increasing number of
# points scored (68, 78, 84, and 94).
# Most notably, over Rounds 7, 8, and 9, the number of points scored from
# 2-pointers kept decreasing (54, 48, and 42, respectively; first, second, and
# 4th best, respectively), while the number of points scored from 3-pointers
# kept increasing (12, 24, and 39, respectively; worst, 6th, and best,
# respectively).

# Between Round 5 and Round 8, Pallacanestro Reggiana conceded an increasingly
# higher eFG% (≈ 39.8%, ≈ 44.6%, ≈ 47.6%, and ≈ 69.4%, against Cantù, Treviso,
# Venezia, and Varese, respectively; the latter is the best performance among
# the opponents faced so far).

# Optional cleanup
rm(gbg_sc_opp, gbg_sc_team, obox_team_full, tbox_team_full, palette_sc_team_gbg,
   barline_gbg_sc, gbg_sc)


# 1.3 PLAYER AVERAGE SCORING COMPOSITION ANALYSIS: 10 BEST LBA SCORERS (PPG)####

# Compute the average scoring composition for players who played at least five
# games over the 2026/2027 LBA regular season so far, and retain the 10 best LBA
# scorers (i.e., scoring the most points-per-game)

pbox_lba_sc <- pbox_lba %>%
  subset(GP >= 5)

avg_sc_lba_players_top10 <- pbox_lba_sc %>%
  avg_sc() %>%
  mutate(Player = pbox_lba_sc$Player, .before = 1) %>%
  filter(`AVG PTS Ranking` %in% c(1:10))

# Define a function to create a barline plot of the scoring composition for the
# 10 best LBA scorers
barline_player_sc <- function(player_sc_df, palette_sc) {
  barline(data = player_sc_df, id = "Player",
          bars = c("AVG FTS", "AVG P3S", "AVG P2S"), line = "eFG%",
          order.by="AVG PTS", labels.bars = c("AVG FTS", "AVG P3S", "AVG P2S"),
          title = "Average Scoring Composition Of The 10 Best LBA Scorers") +
    scale_fill_manual(values = palette_sc,
                      breaks = c("AVG FTS", "AVG P3S", "AVG P2S"),
                      labels = c("Free throws", "3-pointers", "2-pointers"),
                      name = "Average Points Scored From") +
    guides(x = guide_axis(angle = 45),
           y = guide_axis(title = "Average Points Scored"))
}

list_plot[[5]] <- barline_player_sc(avg_sc_lba_players_top10,
                                    palette_sc_players_lba)

# Retain selected statistics for the 10 best LBA scorers
list_tables[[5]] <- avg_sc_lba_players_top10 %>%
  select(Player, Team, GP, `AVG PTS`, `AVG P2S`, `AVG P2A`, `P2%`, `AVG P3S`,
         `AVG P3A`, `P3%`, `AVG FTS`, `AVG FTA`, `FT%`, `eFG%`) %>%
  mutate(across(c(-Player, -Team, -GP), ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG PTS`))

# Treviso and Trieste feature two players each among the ten best LBA scorers
# (DeWayne Russel and JP Macura for Treviso, Lajae Jones and Langston Galloway
# for Trieste).

# On average, the two best LBA scorers (Quincy Olivari and Hunter Hale,
# averaging ≈ 21.6 and ≈ 21.2 points per game, respectively) both score 12
# points from 3-pointers (the most league-wide) on ≈ 9.3 and ≈ 10.3 attempts per
# game, respectively (second-most and the most league-wide, respectively).
# Additionally, they average 4 and ≈ 4.1 points scored from free throws,
# respectively (third-most and second-most league-wide, respectively).
# Notably, Olivari shoots with eFG% ≈ 57.7% (third-highest among the 10 best LBA
# scorers, trailing only Jahmi'us Ramsey and Charlie Moore, which are shooting
# with eFG% ≈ 59.6% and ≈ 59.5%, respectively).

# Interestingly, DeWayne Russel scores ≈ 9.8 of his ≈ 18.9 points per game
# (third-best LBA scorer) from 2-pointers (the second-most league-wide), on
# ≈ 9.1 2-point attempts per game (also the second-most league-wide).

# N.B. Jaylen Barford is Pallacanestro Reggiana best scorer and the 12th best
# scorer league-wide, averaging 16 points per game.

# Optional cleanup
rm(avg_sc_lba_players_top10, pbox_lba_sc, palette_sc_players_lba)


# 1.4 PLAYER AVERAGE SCORING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ####

# Compute the average scoring composition for all players of the team of
# interest who played at least five games over the 2026/2027 LBA regular season

pbox_team_sc <- pbox_lba %>%
  subset(Team == team_analyzed & GP >= 5)

avg_sc_team <- pbox_team_sc %>%
  avg_sc() %>%
  select(-Team) %>%
  mutate(Player = pbox_team_sc$Player, .before = 1)

# Create a barline plot of the scoring composition for all players of the team
# of interest
list_plot[[6]] <- barline_player_sc(avg_sc_team, palette_sc_players_team) +
  labs(title = paste0("Average Scoring Composition For Players Of ",
                      team_analyzed_title))

# Retain selected statistics
list_tables[[6]] <- avg_sc_team %>%
  select(Player, GP, `AVG PTS`, `AVG P2S`, `AVG P2A`, `P2%`, `AVG P3S`,
         `AVG P3A`, `P3%`, `AVG FTS`, `AVG FTA`, `FT%`, `eFG%`) %>%
  mutate(across(c(-Player, -GP), ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG PTS`))

# Jaylen Barford leads Pallacanestro Reggiana players included in the analysis
# in average points scored,  with 16 points per game (12th league-wide).
# Additionally, he is the only player of this subset currently averaging more
# than 10 points per game along with Riccardo Visconti (scoring 11 PPG).
# Barford also leads in average points scored from 2-pointers with ≈ 8.2,
# followed by Jaime Echenique with ≈ 7.8 (whose scoring is overwhelmingly from
# two-pointers).
# The same goes for average 2-pointers attempted, with ≈ 8.8 and ≈ 5.8,
# respectively.
# Echenique records the highest percentage of 2-pointers scored with ≈ 67.4%,
# followed by Luca Severini and Tomas Woldetensae, both tied at ≈ 66.7%.
# However, the latter two average a much lower number of 2-pointers attempted,
# with ≈ 1.3 and ≈ 1.2, respectively).
# Specifically, Severini has a substantially more 3-point-oriented scoring
# profile, as he leads in average points scored from 3-pointers with ≈ 5.7,
# followed by Barford and Visconti with ≈ 5.3 and 5, respectively.
# However, the highest percentage of 3-pointers scored belongs to Lorenzo
# Uglietti with ≈ 54.5% (although on a limited average number of 3-pointers
# attempted, with ≈ 1.2), followed by Severini and Visconti with ≈ 41.5% and
# ≈ 34.1%, respectively.

# N.B. Plotting the percentage scoring composition would remove the size of the
# scoring contribution.
# In player-level barline plots, Tomas Woldetensae receives the same visual
# space as Jaylen Barford despite a much smaller scoring total.
# That is not an error: it means the percentage figure needs context (total
# points in labels, a companion absolute figure, or a clearly stated inclusion
# threshold).

# Optional cleanup
rm(avg_sc_team,pbox_team_sc,palette_sc_players_team,avg_sc,barline_player_sc)


# 2. REBOUNDING COMPOSITION ANALYSIS ###########################################


# 2.1 AVERAGE REBOUNDING COMPOSITION ANALYSIS OF LBA TEAMS #####################

# Define a function to compute and rank the average rebounding composition for
# all teams
avg_reb <- function(box_lba) {
  avg_reb_df <- box_lba %>%
    select(Team, GP, OREB, DREB) %>%
    mutate(REB = OREB + DREB,
           `AVG REB` = REB / GP,
           `AVG REB Ranking` = rank(desc(`AVG REB`), ties.method = "min"),
           `AVG OREB` = OREB / GP,
           `AVG OREB Ranking` = rank(desc(`AVG OREB`), ties.method = "min"),
           `AVG DREB` = DREB / GP,
           `AVG DREB Ranking` = rank(desc(`AVG DREB`), ties.method = "min")) %>%
    relocate(OREB, .before = `AVG OREB`) %>%
    relocate(DREB, .before = `AVG DREB`)
  return(avg_reb_df)
}

avg_reb_lba <- avg_reb(tbox_lba)

avg_reb_lba_opp <- avg_reb(obox_lba)

# Compute Possessions, PACE, ORtg/DRtg, and Four Factors for all teams
lba_FF <- fourfactors(tbox_lba, obox_lba)

# Include REB%-Off-related information
avg_reb_lba <- avg_reb_lba %>%
  mutate(`REB%` = lba_FF$F3.Off,
         `REB% Ranking` = rank(desc(`REB%`), ties.method = "min"))

avg_reb_lba_opp <- avg_reb_lba_opp %>%
  mutate(`REB%` = 100 - lba_FF$F3.Def,
         `REB% Ranking` = rank(desc(`REB%`), ties.method = "min"))

# Define a function to create a barline plot of the average rebounding
# composition for all teams and their opponents, highlighting the team of
# interest, the teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average number of total
# rebounds.
# The gray line indicates the REB% of each team (whose scale is on the right
# vertical axis).
barline_avg_reb <- function(avg_reb_df) {
  barline(data = avg_reb_df, id = "Team", bars = c("AVG OREB", "AVG DREB"),
          line = "REB%", order.by = "AVG REB",
          title = "Average Rebounding Composition of LBA Teams") +
    aes(fill=interaction(Variables, case_when(ID == team_analyzed ~ "Analyzed",
                                                ID %in% teams_faced ~ "Faced",
                                                TRUE ~ "To face"), sep = " | "),
        group = Variables) +
    scale_fill_manual(
      values = palette_reb_lba_sel, breaks = names(palette_reb_lba_sel),
      labels = c(paste0(team_analyzed_title, ": Offensive Rebounds"),
                 paste0(team_analyzed_title, ": Defensive Rebounds"),
                 "Teams Faced: Offensive Rebounds",
                 "Teams Faced: Defensive Rebounds",
                 "Teams Yet To Face: Offensive Rebounds",
                 "Teams Yet To Face: Defensive Rebounds"),
      name = "Average Number Of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title="Average Rebounds"),
           fill = guide_legend(ncol = 2, byrow = TRUE))
}

list_plot[[7]] <- barline_avg_reb(avg_reb_lba)

list_plot[[8]] <- barline_avg_reb(avg_reb_lba_opp)

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced
avg_reb_stats <- function(avg_reb_df, team_tofilter) {
  avg_reb_df_stats <- avg_reb_df %>%
    filter(Team %in% team_tofilter) %>%
    select(`AVG REB`, `AVG OREB`, `AVG DREB`, `REB%`) %>%
    summarise(across(everything(), ~ mean(.x, na.rm = TRUE))) %>%
    mutate(across(everything(), ~ round(.x, digits = 2)))
  return(avg_reb_df_stats)
}

list_tables[[7]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_reb_stats(avg_reb_lba, team_analyzed),
        avg_reb_stats(avg_reb_lba, teams_faced),
        avg_reb_stats(avg_reb_lba, teams_toface)))

list_tables[[8]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_reb_stats(avg_reb_lba_opp, team_analyzed),
        avg_reb_stats(avg_reb_lba_opp, teams_faced),
        avg_reb_stats(avg_reb_lba_opp, teams_toface)))

# Pallacanestro Reggiana collects ≈ 35.8 rebounds per game (5th-worst
# league-wide and leading only Cantù, Tortona, Scafati, and Napoli, which
# average ≈ 35.4, 35, ≈ 34.1, and 33 rebounds per game, respectively).
# Of these ≈ 35.8 rebounds per game, ≈ 12.3 are offensive rebounds (8th
# league-wide), and ≈ 23.4 are defensive rebounds (4th-worst league-wide and
# leading only Scafati, Varese, and Napoli, which average ≈ 23.3, ≈ 23.1, and
# ≈ 21.7 offensive rebounds per game, respectively).
# Additionally, Pallacanestro Reggiana has REB% Off ≈ 30.7% (4th-worst
# league-wide and leading only Scafati, Tortona, and Cantù, which have REB% Off
# 30.6%, ≈ 29.4%, and ≈ 26.6%, respectively; notably, Tortona and Cantù are the
# only teams with REB% Off < 30%).

# The team with the highest REB% Off is (by far) Verona, recording REB% Off ≈
# 40.7% (the only one recording REB% Off > 40% and ≈ 4.8 percentage points
# higher than Treviso, recording the second-highest REB% Off = 35.9%).
# Indeed Verona and Treviso average the most offensive rebounds per game, with
# ≈ 14.8 and 14, respectively.

# Pallacanestro Reggiana is tied with Treviso for the highest number of rebounds
# conceded to the opponents (≈ 39.9).
# Of these, 12 are offensive rebounds (8th league-wide, tied with Maxima Roma),
# and ≈ 27.9 are defensive rebounds (the worst league-wide).
# Additionally, Pallacanestro Reggiana concedes REB% Off ≈ 33.9% (7th-highest
# league-wide).

# On the other side, Verona is the team conceding the lowest number of rebounds
# (≈ 32.3) and defensive rebounds (≈ 21.6) to the opponents, along with the
# third-lowest number of offensive rebounds (≈ 10.8, trailing only Udine and
# Scafati with ≈ 10.3 and ≈ 9.1, respectively).
# Udine and Scafati are indeed the team conceding the lowest REB% Off to their
# respective opponents (≈ 28.9% and ≈ 28.1%, respectively), and the only ones
# conceding REB% Off < 30%. 

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[7]]), the team is trailing in every statistical category, apart
# from per-game offensive rebounds grabbed.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[8]]), the team is leading (i.e., conceding more) in every
# statistical category, apart from per-game offensive rebounds allowed.

# Optional cleanup
rm(avg_reb_lba, avg_reb_lba_opp, palette_reb_lba_sel, avg_reb_stats,
   barline_avg_reb)


# 2.2 GAME-BY-GAME REBOUNDING COMPOSITION: FOCUS ON A SELECTED TEAM ############

# Retrieve opponents' and teams' DREB (needed to compute game-level REB% Off and
#REB% Def, respectively) and store them in a numeric vector
dreb_opp <- obox_lba_full$OppDREB[which(obox_lba_full$Team == team_analyzed)]
dreb_team <- tbox_lba_full$DREB[which(tbox_lba_full$Team == team_analyzed)]

# Compute the rebounding composition for all games played by a team of interest
# during the 2026/2027 LBA regular season so far

tbox_team_full <- tbox_lba_full %>%
  subset(Team == team_analyzed) %>%
  mutate(GP = 1L, .before = 1)

obox_team_full <- obox_lba_full %>%
  subset(Team == team_analyzed) %>%
  select(-c(OREB, DREB)) %>%
  rename(OREB = OppOREB, DREB = OppDREB) %>%
  mutate(GP = 1L, .before = 1)

gbg_reb <- function(box_team_full) {
  gbg_reb_df <- box_team_full %>%
    avg_reb() %>%
    mutate(Opponent = paste(tbox_team_full$Round, teams_faced, sep = " - "),
           `REB%` = (OREB / (OREB + dreb_opp)) * 100,
           `REB% Ranking` = rank(desc(`REB%`), ties.method = "min")) %>%
    mutate(`REB%` = round(`REB%`, 2)) %>%
    select(-c(Team, GP, `AVG REB`, `AVG OREB`, `AVG DREB`)) %>%
    rename(`REB Ranking` = `AVG REB Ranking`,
           `OREB Ranking` = `AVG OREB Ranking`,
           `DREB Off Ranking` = `AVG DREB Ranking`) %>%
    relocate(Opponent, .before = 1)
}

# Retain selected statistics for the team of interest and the teams it faced

list_tables[[9]] <- gbg_reb(tbox_team_full)

list_tables[[10]] <- obox_team_full %>%
  gbg_reb() %>%
  mutate(`REB%` = round((OREB / (OREB + dreb_team)) * 100, 2),
         `REB% Ranking` = rank(desc(`REB%`), ties.method = "min"))

# Define a function to create a barline plot of the rebounding composition of
# both the team of interest and its opponents for all games played by the team
# of interest during the 2026/2027 LBA regular season
barline_gbg_reb <- function(gbg_reb_df) {
  barline(data = gbg_reb_df, id = "Opponent", bars = c("OREB", "DREB"),
          line = "REB%", order.by = "Opponent", decreasing = FALSE,
          title = paste0("Game-By-Game Rebounding Composition of ",
                         team_analyzed_title)) +
    scale_fill_manual(values = palette_reb_team_gbg, breaks = c("OREB", "DREB"),
                      labels = c("Offensive Rebounds", "Defensive Rebounds"),
                      name = "Number of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title = "Rebounds"))
}

list_plot[[9]] <- barline_gbg_reb(list_tables[[9]])

list_plot[[10]] <- barline_gbg_reb(list_tables[[10]])

# Against Treviso (Round 6), Pallacanestro Reggiana recorded the best rebounding
# performance, as it grabbed the most rebounds (53), offensive rebounds (22), and
# defensive rebounds (31), while also recording the best REB% Off (≈ 42.3%).
# The (arguably) worst performance came against Verona (Round 4), where
# Pallacanestro Reggiana grabbed the least rebounds (24) and defensive rebounds
# (15), the third-least offensive rebounds (9, tied with Varese on Round 8),
# and recorded the second-lowest REB% Off (≈ 25.7%, leading only that against
# Tortona on Round 3, with ≈ 19.5%) while conceding the highest REB% Off
# (≈ 46.4%).

# Optional cleanup
rm(obox_team_full, tbox_team_full, dreb_opp, dreb_team, palette_reb_team_gbg,
   barline_gbg_reb, gbg_reb)


# 2.3 PLAYER AVERAGE REBOUNDING COMPOSITION ANALYSIS: 10 BEST LBA REBOUNDERS (RPG)####

# Compute the average rebounding composition for players who played at least
# five games over the 2026/2027 LBA regular season so far, and retain the 10
# best LBA rebounders (i.e., averaging the most rebounds-per-game)

pbox_lba_reb <- pbox_lba %>%
  subset(GP >= 5)

avg_reb_lba_players_top10 <- pbox_lba_reb %>%
  avg_reb() %>%
  mutate(Player = pbox_lba_reb$Player, .before = 1) %>%
  filter(`AVG REB Ranking` %in% c(1:10))

# Define a function to create a barline plot of the rebounding composition for
# the 10 best LBA rebounders
barline_player_reb <- function(player_reb_df, palette_reb) {
  barline(data = player_reb_df, id = "Player", bars = c("AVG OREB", "AVG DREB"),
          line = "AVG REB", order.by = "AVG REB",
          labels.bars = c("AVG OREB", "AVG DREB"), label.line = "",
          title="Average Rebounding Composition Of The 10 Best LBA Rebounders")+
    scale_fill_manual(
      values = palette_reb, breaks = c("AVG OREB", "AVG DREB"),
      labels = c("Offensive Rebounds", "Defensive Rebounds"),
      name = "Average Number Of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title="Average Rebounds"))
}
# N.B. REB% Off cannot be computed at player-level with the data available

list_plot[[11]] <- barline_player_reb(avg_reb_lba_players_top10,
                                      palette_reb_players_lba)

# Retain selected statistics for the 10 best LBA rebounders
list_tables[[11]] <- avg_reb_lba_players_top10 %>%
  select(Player, Team, `AVG REB`, `AVG OREB`, `AVG DREB`) %>%
  mutate(across(c(-Player, -Team), ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG REB`))

# Mike Tobey (Verona) and Lajae Jones (Trieste) are (by far) the best LBA
# rebounders, averaging ≈ 10.4 and ≈ 9.1 rebounds per game, respectively.
# Most notably, Tobey (the only LBA player averaging more than 10 rebounds per
# game) also ranks first in offensive rebounds per game league-wide (≈ 4.2),
# followed by Skylar Spencer with ≈ 3.1 (which is the 4th-best LBA rebounder,
# averaging ≈ 6.6 rebounds per game).
# As for Jones, he ranks first in terms of average defensive rebounds with ≈ 6.6,
# followed by Tobey with ≈ 6.2.
# It is worth noting that Jones is also among the 10 best LBA scorers, ranking
# 5th.

# N.B. Derek Ogbeide is Pallacanestro Reggiana best rebounder and the 12th best
# rebounder league-wide, averaging ≈ 5.9 rebounds per game.

# Optional cleanup
rm(avg_reb_lba_players_top10, pbox_lba_reb, palette_reb_players_lba)


# 2.4 PLAYER AVERAGE REBOUNDING COMPOSITION ANALYSIS: FOCUS ON A SELECTED TEAM ####

# Compute the average rebounding composition for all players of the team of
# interest who played at least five games over the 2026/2027 LBA regular season

pbox_team_reb <- pbox_lba %>%
  subset(Team == team_analyzed & GP >= 5)

avg_reb_team <- pbox_team_reb %>%
  avg_reb() %>%
  select(-Team) %>%
  mutate(Player = pbox_team_reb$Player, .before = 1)

# Create a barline plot of the rebounding composition for all players of the
# team of interest
list_plot[[12]] <- barline_player_reb(avg_reb_team, palette_reb_players_team) +
  labs(title = paste0("Average Rebounding Composition For Players Of ",
                      team_analyzed_title))

# Retain selected statistics
list_tables[[12]] <- avg_reb_team %>%
  select(Player, `AVG REB`, `AVG OREB`, `AVG DREB`) %>%
  mutate(across(-Player, ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG REB`))

# Derek Ogbeide leads Pallacanestro Reggiana players included in the analysis
# in average rebounds (≈ 5.9, 12th league-wide), followed by JT Thor and Luca
# Severini with 4 and ≈ 3.8, respectively.
# Ogbeide also leads the players included in the analysis in average defensive
# rebounds with ≈ 4.4, followed by Jaime Echenique (≈ 2.9) and Speedy Smith (2.8).
# Severini leads the players included in the analysis in average offensive
# rebounds with ≈ 1.8, followed by Ogbeide (1.5), Thor, and Lorenzo Uglietti
# (the latter two tied at ≈ 1.3).

# The contribution of Echenique (one of the team's two centers, along with
# Ogbeide) to the team's rebounding performance has likely been slowed down by a
# recent injury, forcing him to play limited minutes over the last few games
# (and miss Round 8's game against Varese altogether).

# Optional cleanup
rm(avg_reb_team, pbox_team_reb, palette_reb_players_team, avg_reb,
   barline_player_reb)


# 3. STEALS AND BLOCKS COMPOSITION ("STOCKS") ANALYSIS #########################


# 3.1 AVERAGE STOCKS ANALYSIS OF LBA TEAMS #####################################

# Define a function to compute and rank the average stocks for all teams
avg_stocks <- function(box_lba) {
  avg_stocks_df <- box_lba %>%
    select(Team, GP, STL, BLK, TOV) %>%
    mutate(STOCKS = STL + BLK,
           `AVG STOCKS` = STOCKS / GP,
           `AVG STOCKS Ranking` = rank(desc(`AVG STOCKS`), ties.method = "min"),
           `AVG STL` = STL / GP,
           `AVG STL Ranking` = rank(desc(`AVG STL`), ties.method = "min"),
           `AVG BLK` = BLK / GP,
           `AVG BLK Ranking` = rank(desc(`AVG BLK`), ties.method = "min"),
           `AVG TOV` = TOV / GP,
           `AVG TOV Ranking` = rank(desc(`AVG TOV`), ties.method = "min")) %>%
    relocate(STL, .before = `AVG STL`) %>%
    relocate(BLK, .before = `AVG BLK`) %>%
    relocate(TOV, .before = `AVG TOV`)
  return(avg_stocks_df)
}

avg_stocks_lba <- avg_stocks(tbox_lba)

avg_stocks_lba_opp <- avg_stocks(obox_lba)

# Include information related to the TO Ratio
avg_stocks_lba <- avg_stocks_lba %>%
  mutate(`TO Ratio` = lba_FF$F2.Off,
         `TO Ratio Ranking` = rank(desc(`TO Ratio`), ties.method = "min"))

avg_stocks_lba_opp <- avg_stocks_lba_opp %>%
  mutate(`TO Ratio` = lba_FF$F2.Def,
         `TO Ratio Ranking` = rank(desc(`TO Ratio`), ties.method = "min"))

# Define a function to create a barline plot of the average stocks composition
# for all teams and their opponents, highlighting the team of interest, the
# teams it already faced, and those yet to be faced.
# Bars are sorted (in decreasing order) according to the average number of
# stocks.
# The gray line indicates the TO Ratio of each team (whose scale is on the right
# vertical axis).
barline_avg_stocks <- function(avg_stocks_df) {
  barline(data = avg_stocks_df, id = "Team", bars = c("AVG BLK", "AVG STL"),
          line = "TO Ratio", order.by = "AVG STOCKS",
          title = "Average STOCKS (Steals + Blocks) of LBA Teams") +
    aes(fill=interaction(Variables, case_when(ID == team_analyzed ~ "Analyzed",
                                                ID %in% teams_faced ~ "Faced",
                                                TRUE ~ "To face"), sep = " | "),
        group = Variables) +
    scale_fill_manual(
      values = palette_stocks_lba_sel, breaks = names(palette_stocks_lba_sel),
      labels = c(paste0(team_analyzed_title, ": Blocks"),
                 paste0(team_analyzed_title, ": Steals"),
                 "Teams Faced: Blocks", "Teams Faced: Steals",
                 "Teams Yet To Face: Blocks", "Teams Yet To Face: Steals"),
      name = "Average Number Of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title = "Average STOCKS"),
           fill = guide_legend(ncol = 2, byrow = TRUE))
}

list_plot[[13]] <- barline_avg_stocks(avg_stocks_lba)

list_plot[[14]] <- barline_avg_stocks(avg_stocks_lba_opp)

# Define a function to compute averages of selected statistics for the team of
# interest, the teams it already faced, and those yet to be faced
avg_stocks_stats <- function(avg_stocks_df, team_tofilter) {
  avg_stocks_df_stats <- avg_stocks_df %>%
    filter(Team %in% team_tofilter) %>%
    select(`AVG STOCKS`, `AVG STL`, `AVG BLK`, `TO Ratio`) %>%
    summarise(across(everything(), ~ mean(.x, na.rm = TRUE))) %>%
    mutate(across(everything(), ~ round(.x, digits = 2)))
  return(avg_stocks_df_stats)
}

list_tables[[13]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_stocks_stats(avg_stocks_lba, team_analyzed),
        avg_stocks_stats(avg_stocks_lba, teams_faced),
        avg_stocks_stats(avg_stocks_lba, teams_toface)))

list_tables[[14]] <- cbind(
  data.frame(Team = c(team_analyzed_title, "Teams Faced", "Teams Yet To Face")),
  rbind(avg_stocks_stats(avg_stocks_lba_opp, team_analyzed),
        avg_stocks_stats(avg_stocks_lba_opp, teams_faced),
        avg_stocks_stats(avg_stocks_lba_opp, teams_toface)))

# Pallacanestro Reggiana ranks second league-wide in terms of average number of
# steals and blocks combined with ≈ 10.9 (trailing only Milano with ≈ 11.7).
# Specifically, it averages ≈ 7.9 steals per game (the second-most league-wide,
# trailing only Varese with 8) and 3 blocks per game (the 5th-most league-wide,
# tied with Cantù and trailing Trieste, Verona, Bologna, and Milano with ≈ 3.1,
# ≈ 3.3, ≈ 3.6, and ≈ 4.1, respectively).
# Besides Milano and Pallacanestro Reggiana, the only other LBA team averaging
# more than 10 STOCKS per game is Varese (≈ 10.6).

# On the other side, Tortona is (by far) last league-wide in terms of average
# number of steals and blocks combined (≈ 5.2, ≈ 2.3 less than Maxima Roma, the
# second-worst team with ≈ 7.6).
# Specifically, it averages ≈ 3.9 steals per game (the worst league-wide), and
# ≈ 1.3 blocks per game (the second-worst league-wide, leading only Maxima Roma
# with ≈ 0.9).

# As for turnovers, Pallacanestro Reggiana records the 6th-highest average
# number of turnovers per game with ≈ 13.7 (along with the 7th-highest TO Ratio
# with ≈ 17.6).
# Trento records the most turnovers per game with ≈ 16.8 (along with the highest
# TO Ratio league-wide with ≈ 21.7, the only LBA team with TO Ratio > 20).
# To make up for its STOCKS-related struggles, Tortona records the lowest
# average number of turnovers per game with ≈ 10.3 (along with the lowest TO
# Ratio league-wide with 13.96, the only LBA team with TO Ratio < 14).

# As for opponents' statistics, Pallacanestro Reggiana concedes the 9th-highest
# (7th-lowest) average number of steals and blocks combined with ≈ 8.9 (tied
# with Trieste).
# Specifically, it concedes ≈ 6.9 steals per game (6th-most league-wide) and 2
# blocks per game (third-least league-wide, tied with Maxima Roma and trailing
# only Bologna and Venezia with ≈ 1.7 and ≈ 1.6, respectively).
# Additionally, it forces ≈ 15.1 opponents' turnovers per game, the second-most
# league-wide (trailing only Varese with ≈ 16.3), resulting in an opponents'
# TO Ratio ≈ 19.6 (third-highest league-wide, trailing only Napoli and Varese
# with ≈ 19.9 and 20.9, respectively; notably, Varese is the only LBA team
# forcing an opponents' TO Ratio > 20).

# When comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[13]]), the team is leading in every statistical category.

# On the other hand, when taking into account opponents' statistics and
# comparing Pallacanestro Reggiana (average) statistics with the respective
# averages of both the teams it already faced and those yet to face (table in
# list_tables[[14]]), the team is leading (i.e., conceding more) in per-game
# steals and TO Ratio, and trailing (i.e., conceding less) in per-game blocks.

# Optional cleanup
rm(avg_stocks_lba, avg_stocks_lba_opp, lba_FF, palette_stocks_lba_sel,
   avg_stocks_stats, barline_avg_stocks)


# 3.2 GAME-BY-GAME STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM ###################

# Filter tbox_lba_full for the team of interest
tbox_team_full <- tbox_lba_full %>%
  subset(Team == team_analyzed) %>%
  mutate(GP = 1L, .before = 1)

obox_team_full <- obox_lba_full %>%
  subset(Team == team_analyzed) %>%
  select(-c(BLK, TOV, STL)) %>%
  rename(BLK = OppBLK, TOV = OppTOV, STL = OppSTL) %>%
  mutate(GP = 1L, .before = 1)

# Retrieve the number of team and opponents' TOV for each game played by the
# team of interest (needed to compute game-level TO Ratio Off) and store them in
# a numeric vector
tov_team <- tbox_team_full$TOV
tov_opp <- obox_team_full$TOV

# Compute the number of possessions both for the team of interest and the teams
# it faced (needed to compute game-level TO Ratio Off and TO Ratio Def,
# respectively) for each game played by the team of interest, and store them in
# a numeric vector
poss_team <- (tbox_team_full$FG2A + tbox_team_full$P3A) +
  (tbox_team_full$FTA * 0.44) - tbox_team_full$OREB + tbox_team_full$TOV

poss_opp <- (obox_team_full$OppP2A + obox_team_full$OppP3A) +
  (obox_team_full$OppFTA * 0.44) - obox_team_full$OppOREB + obox_team_full$TOV

# Define a function to compute stocks for all games played by a team of interest
# during the 2026/2027 LBA regular season so far
gbg_stocks <- function(box_team_full) {
  gbg_stocks_df <- box_team_full  %>%
    avg_stocks() %>%
    mutate(Opponent = paste(tbox_team_full$Round, teams_faced, sep = " - "),
           `TO Ratio` = (tov_team / poss_team) * 100,
           `TO Ratio Ranking` = rank(desc(`TO Ratio`),
                                         ties.method = "min")) %>%
    mutate(`TO Ratio` = round(`TO Ratio`, 2)) %>%
    select(-c(Team, GP, `AVG STOCKS`, `AVG STL`, `AVG BLK`, `AVG TOV`)) %>%
    rename(`STOCKS Ranking`=`AVG STOCKS Ranking`, `STL Ranking`=`AVG STL Ranking`,
           `BLK Ranking`=`AVG BLK Ranking`, `TOV Ranking`=`AVG TOV Ranking`) %>%
    relocate(Opponent, .before = 1)
  return(gbg_stocks_df)
}

list_tables[[15]] <- gbg_stocks(tbox_team_full)

list_tables[[16]] <- gbg_stocks(obox_team_full) %>%
  mutate(`TO Ratio` = (tov_opp / poss_opp) * 100,
         `TO Ratio Ranking` = rank(desc(`TO Ratio`),
                                   ties.method = "min")) %>%
  mutate(`TO Ratio` = round(`TO Ratio`, 2))

# Create a barline plot of the stocks for all games played by the team of
# interest during the 2026/2027 LBA regular season so far
barline_gbg_stocks <- function(gbg_stocks_df) {
  barline(data = gbg_stocks_df, id = "Opponent", bars = c("BLK", "STL"),
          line = "TO Ratio", order.by = "Opponent", decreasing = FALSE,
          title = paste0("Game-By-Game STOCKS (Steals + Blocks) of ",
                         team_analyzed_title)) +
    scale_fill_manual(values = palette_stocks_team_gbg, breaks=c("BLK", "STL"),
                      labels = c("Blocks", "Steals"), name = "Number of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title = "STOCKS"))
}

list_plot[[15]] <- barline_gbg_stocks(list_tables[[15]])

list_plot[[16]] <- barline_gbg_stocks(list_tables[[16]])

# Over the last four games, Pallacanestro Reggiana recorded increasingly more
# steals (4, 6, 8, and 12).
# Specifically, on Round 9 (against Trieste), it recorded its season-best
# performance in terms of both steals (12) and blocks (5, tied with Round 2 and
# 6 against Napoli and Treviso, respectively).
# On the other side, it also recorded the second-highest number of turnovers in
# a single game (18, behind Round 1's 19 only).
# Additionally, on Round 3 (against Trieste), Pallacanestro Reggiana recorded
# just five turnovers, with a TO Ratio of just ≈ 6.5 (both season-lows).
# Furthermore, on Round 1 (against Trieste), it managed to suffer no blocks (the
# only such instance so far).

# Optional cleanup
rm(obox_team_full, tbox_team_full, palette_stocks_team_gbg, poss_opp, poss_team,
   tov_opp, tov_team, barline_gbg_stocks, gbg_stocks)


# 3.3 PLAYER AVERAGE STOCKS ANALYSIS: 10 BEST LBA PLAYERS ######################

# Compute the average stocks for players who played at least five games over the
# 2026/2027 LBA regular season so far, and retain the 10 best LBA players by
# average stocks (i.e., averaging the highest sum of per-game steals and blocks)

pbox_lba_stocks <- pbox_lba %>%
  subset(GP >= 5)

avg_stocks_lba_players_top10 <- pbox_lba_stocks %>%
  avg_stocks() %>%
  mutate(Player = pbox_lba_stocks$Player, .before = 1) %>%
  filter(`AVG STOCKS Ranking` %in% c(1:10))

# Define a function to create a barline plot of the rebounding composition for
# the 10 best LBA rebounders; also include TOV-related information
barline_player_stocks <- function(player_stocks_df, palette_stocks) {
  barline(data = player_stocks_df, id = "Player", bars = c("AVG BLK","AVG STL"),
          line = "AVG TOV", order.by = "AVG STOCKS",
          labels.bars = c("AVG BLK", "AVG STL"),
          title = "Best LBA Players By Average STOCKS (Steals + Blocks)") +
    scale_fill_manual(
      values = palette_stocks, breaks = c("AVG BLK", "AVG STL"),
      labels = c("Blocks", "Steals"), name = "Average Number Of") +
    guides(x = guide_axis(angle = 45), y = guide_axis(title = "Average STOCKS"))
}
# N.B. TO Ratio cannot be computed at player-level with the data available

list_plot[[17]] <- barline_player_stocks(avg_stocks_lba_players_top10,
                                         palette_stocks_players_lba)

# Retain selected statistics for the 10 best LBA scorers
list_tables[[17]] <- avg_stocks_lba_players_top10 %>%
  select(Player, Team, `AVG STOCKS`, `AVG STL`, `AVG BLK`, `AVG TOV`) %>%
  mutate(across(c(-Player, -Team), ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG STOCKS`))

# Lajae Jones leads the league (by a fair margin) in average STOCKS per game
# (≈ 3.4), further confirming his impact on both ends of the court (indeed he
# ranks among the 10 best LBA players in both points and rebounds per game).
# Specifically, he averages ≈ 1.8 steals per game (4th league-wide) and leads
# the league in blocks per game with ≈ 1.7.
# Furthermore, he records just ≈ 1.2 turnovers per game, the second-least among
# STOCKS leaders (tied with Ze'Rik Onyema) and trailing only John Brown with 1.

# A similar impact is provided by JP Macura (≈ 2.4 STOCKS per game, third
# league-wide) and Charlie Moore (≈ 1.9 STOCKS per game, 8th league-wide), both
# ranking among the 10 best LBA scorers.
# Most notably, Macura leads the league in steals per game with ≈ 2.1, while
# Moore averages the most turnovers per game league-wide with ≈ 4.6.
# The latter also recorded no blocks so far in the season, the only such player
# among STOCKS leaders.

# Ze'Rik Onyema (≈ 1.9 STOCKS per game, 6th league-wide and tied with JT Thor)
# and Skylar Spencer (≈ 1.8 STOCKS per game, 9th league-wide and tied with three
# other players) both rank among the 10 best LBA rebounders.

# JT Thor leads Pallacanestro Reggiana in average STOCKS per game with ≈ 1.9
# (6th league-wide and tied with Onyema).
# Most notably, he averages 1 block per game, 6th league-wide and tied with
# other five players, among which there is his teammate Jaime Echenique.

# Optional cleanup
rm(avg_stocks_lba_players_top10, pbox_lba_stocks, palette_stocks_players_lba)


# 3.4 PLAYER AVERAGE STOCKS ANALYSIS: FOCUS ON A SELECTED TEAM #################

# Compute the average stocks for all players of the team of interest who played
# at least five games over the 2026/2027 LBA regular season

pbox_team_stocks <- pbox_lba %>%
  subset(Team == team_analyzed & GP >= 5)

avg_stocks_team <- pbox_team_stocks %>%
  avg_stocks() %>%
  select(-Team) %>%
  mutate(Player = pbox_team_stocks$Player, .before = 1)

# Create a barline plot of the average stocks for all players of the team of
# interest; also include TOV-related information
list_plot[[18]] <- barline_player_stocks(avg_stocks_team,
                                         palette_stocks_players_team) +
  labs(title = paste0("Average STOCKS (Steals + Blocks) For Players Of ",
                      team_analyzed_title))

# Retain selected statistics
list_tables[[18]] <- avg_stocks_team %>%
  select(Player, `AVG STOCKS`, `AVG STL`, `AVG BLK`, `AVG TOV`) %>%
  mutate(across(-Player, ~ round(.x, digits = 2))) %>%
  arrange(desc(`AVG STOCKS`))

# (Besides JT Thor's STOCKS profile, already discussed in Section 3.3) Four
# Pallacanestro Reggiana players recorded no blocks so far in the season (Speedy
# Smith, Riccardo Visconti, Lorenzo Uglietti, and Rob Edwards), consistent with
# their point-/scoring-guard roles.
# Smith leads the team in average steals per game with 1.4 (however, it is worth
# noting he played just five out of nine possible games because of multiple
# injuries).

# Optional cleanup
rm(avg_stocks_team, pbox_team_stocks, palette_stocks_players_team, avg_stocks,
   barline_player_stocks)


# SAVE PLOTS AS PNGs, AND TABLES AS CSVs #######################################

# Change the line colour to blue
for (i in 1:length(list_plot)) {
  list_plot[[i]]$layers[[2]]$aes_params$colour <- "#63B8FF"
  rm(i)
}

# Modify the title of selected barline plots
for (i in c(2, 4, 8, 10, 14, 16)) {
  list_plot[[i]] <- list_plot[[i]] +
    labs(title = paste0(list_plot[[i]]$labels$title, " (Opponents)"))
  rm(i)
}

# Hide the line and its secondary axis in both player-rebounding plots
for (i in c(11, 12)) {
  list_plot[[i]]$layers[[2]]$aes_params$alpha <- 0
  list_plot[[i]] <- list_plot[[i]] +
    guides(y.sec = "none")
  rm(i)
}

# Save plots as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[i], plot = list_plot[[i]], width = 12, height = 6,
         units = "in", dpi = 300)
  rm(i)
}

# Save tables as CSVs
for (i in 1:length(list_tables)) {
  write.csv(list_tables[[i]], path_table[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(list_plot, list_tables, path_plot, path_table, team_analyzed,
   team_analyzed_title, teams_faced, teams_toface)
