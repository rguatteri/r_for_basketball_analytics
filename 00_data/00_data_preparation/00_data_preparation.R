# The following R code cleans up and prepares data to be analyzed using the
# BasketballAnalyzeR package, starting from box scores of games played during 
# the 2026/2027 regular season of the Lega Basket Serie A (LBA) championship.


# Note for the main README #####################################################

# N.B. Running 'RNGkind(sample.kind = "Rounding")' (which sets the Random Number
# Generator [RNG] state for random number generation in R) is required to
# replicate the figures included in the book, as per BasketballAnalyzeR's
# recommendation.
# However, this is not strictly required to reproduce the analyses presented in
# this script.


# Notes ########################################################################

# This workflow is designed for LBA box score CSVs imported to Excel using the
# acquisition procedure described below.
# It is not a general-purpose parser for arbitrary basketball box scores.

# Box scores were retrieved from https://www.legabasket.it/ by first navigating
# to the "Calendario" ("Calendar") section, then to each game played in each
# round.
# Next, for each game, the respective box scores were imported to Excel
# as follows:
# 1. In Excel, navigate to Data > Get & Transform Data > From Web;
# 2. Paste the link to the game-level web page in the "From Web" pop-up window,
# then click "OK";
# 3. In the "Navigator" pop-up window, select the HTML tables storing the box
# scores, then click "Load";
# 4. Load each box score in a distinct worksheet by: hovering onto each table in
# the lateral "Queries & Connections" pop-up panel; double-clicking and
# selecting "Load To..."; in the "Import Data" pop-up window, selecting "Table"
# (under "Select how you want to view this data in your workbook"), then
# clicking "OK".
# 5. Save each worksheet as a distinct CSV file.

# "path/to/box_scores/" (used in the list.files() call) is a fake path, which
# I'm using to hide the real one for privacy purposes.
# The real directory I'm providing the "path" argument with actually is a
# dedicated raw-data directory for the 2026/2027 LBA regular season (that's why
# I'm not including any "Season" and/or "Competition" information).
# Specifically, this nested round/game folder structure directory includes other
# distinct sub-directories (one for each Round), each of them including eight
# sub-sub-directories (one for each game played during a given Round; 16 teams
# take part in the 2026/2027 LBA regular season); eventually, each such
# sub-sub-directory features two CSVs (one for each opponent).
# Each game directory contains exactly two CSVs: one for the home team and one
# for the away team.
# Generated summaries and other derived files are stored outside the raw-data
# directory.

#box_scores/
#  ├── 01/
#  │   └── 01_1_20260926_treviso_bcroma/
#  │        └── 01_1_20260926_away_bcroma.csv
#  |        └── 01_1_20260926_home_treviso.csv
#  │   └── 01_2_20260926_venezia_cantu/
#  │        └── 01_2_20260926_away_cantu.csv
#  |        └── 01_2_20260926_home_venezia.csv
#  │   └── 01_3_20260926_reggio_trento/
#  │        └── 01_3_20260926_away_trento.csv
#  |        └── 01_3_20260926_home_reggio.csv
#  │   └── ...
#  ├── 02/
#  │   └── 02_1_20261003_trento_treviso/
#  │        └── 01_1_20261003_away_treviso.csv
#  |        └── 01_1_20261003_home_trento.csv
#  │   └── 02_2_20261003_napoli_reggio/
#  │        └── 01_2_20261003_away_reggio.csv
#  |        └── 01_2_20261003_home_napoli.csv
#  │   └── 02_3_20261004_bcroma_tortona/
#  │        └── 01_3_20261004_away_tortona.csv
#  |        └── 01_3_20261004_home_bcroma.csv
#  │   └── ...
#  ├── ...

# Each CSV file is named using the following format: RO_G_YYYYMMDD_SIDE_TEAM.csv
# 1. "RO" indicates the (two-digit) Round number (e.g., 01, 02, 03, etc.);
# 2. "G" indicates the game number within a given round, based on the schedule
# (e.g., the first scheduled game of Round 1 is indicated as 01_1, the second
# scheduled game of the same round is indicated as 01_2, etc.); please note that
# G is an identifier assigned within the round, shared by both teams’ files;
# 3. YYYYMMDD indicates the game date in year-month-day format, without
# separators (e.g., Septmeber 26, 2026 becomes 20260926);
# 4. SIDE indicates the team side i.e., whether the team is playing at home
# ("home") or away ("away");
# 5. TEAM indicates the name of the team whose box score is stored in the file;
# please note that a team name must: be a consistent lowercase label; not
# contain underscores, which are used to separate the five file name components.
# Example of two box scores for the same fixture:
# 01_3_20260926_home_reggio.csv
# 01_3_20260926_away_trento.csv

# N.B. Once imported from https://www.legabasket.it/ to a CSV file, an LBA box
# score lacks information on the starting five.
# To retain it, one needs to manually tick the entries related to the starters
# in the 'SF' column of the original box score before reading the file in R.
# Nonetheless, this procedure does not represent a strict requirement for the
# data cleaning and preparation workflow presented here.

# Once read in table format, the original LBA box score CSV file features two
# "extra" rows at the top, listing the names of comprehensive and detailed
# statistical categories, respectively.
# To provide a more easily usable data frame format for LBA box scores, a custom
# box_score_cleanup() function is defined.
# This function removes these first two "extra" rows and renames columns;
# columns are renamed based on https://www.nba.com/stats/help/glossary.
# THE LBA-TO-RENAMED MAPPING IS AVAILABLE IN box_score_cleanup_mapping.txt.
# Please note that using column names that start with numbers (e.g., "2FGM",
# "2FGA", "3PM", "3PA") might cause issues when computing shooting percentages
# in case such names are not quoted appropriately (e.g., using backticks).
# Additionally, all columns (apart from "Player" and "SF") are converted to
# numeric data type to facilitate any further computation
# (indeed columns that should hold numbers are imported as character when
# reading the input CSV file into table, and removing the two "extra" rows does
# not automatically change those column types).
# Please note that the lapply() call introduces NAs by coercion in the
# second-to-last row (related to team statistics) in place of "-" values for
# numeric columns.
# Trying to replace these NAs with "-" would bring the data type of these
# columns back to character.

# box_score_cleanup() expects/assumes the following input file layout/structure
# (once the input file is read in table format).
# 1. 27 columns (in the order documented in box_score_cleanup_mapping.txt).
# 2. The first two rows are category labels (listing the names of comprehensive
# and detailed statistical categories, respectively).
# 3. "The remaining rows contain a valid box score" i.e., player rows follow
# those headers (generally speaking, there are "enough rows to contain the
# expected structure").
# 3.1. The number of rows of a box score can vary depending on the number of
# players a given team registers for a given game; each LBA team can register a
# maximum of 12 players for a game, however, this number can be lower (as low as
# / a minimum of 10 to regularly play an LBA match?).
# 3.2. One "Squadra" ("Team") row and one "TOTALI" ("TOTALS") row are expected
# to be the second-to-last and last row of a box score, respectively.
# The "Squadra" row lists team-level values for selected statistical
# categories (points, rebounds, fouls, steals, turnovers).
# The "TOTALI" row lists cumulative statistics.
# Exactly one "Squadra" row and one "TOTALI" row are expected to exist in an
# LBA box score.
# The exports from the first nine rounds of the 2026/2027 season (144 team box 
# scores) were tested against these structural assumptions and passed the checks
# (deliberately altered examples were also used to confirm that the validation
# version detected selected layout errors).

# Setup ########################################################################

box_score_cleanup <- function(box_score) {
  box_score_clean <- box_score[3:nrow(box_score), ]
  colnames(box_score_clean) <- c("Player", "PTS", "MIN", "SF", "PF", "PFD",
                                 "FG2M", "FG2A", "FG2%", "SC", "P3M", "P3A",
                                 "P3%", "FTM", "FTA", "FT%", "OREB", "DREB",
                                 "REB","BLK", "BLKA", "TOV", "STL", "AST",
                                 "League Rating", "OER", "+/-")
  numeric_columns <- setdiff(seq_along(box_score_clean), c(1, 4))
  box_score_clean[numeric_columns] <- lapply(box_score_clean[numeric_columns],
                                             as.numeric)
  return(box_score_clean)
}

# Load all required packages
library(dplyr)
library(stringr)

# Store all file paths of all box scores of interest in a character vector.
# Replace the file path supplied to the 'path' argument with a real one
box_scores_lba_path <- list.files(
  path = "path/to/box_scores/",
  pattern = "^[0-9]{2}_.*\\.csv$",
  full.names = TRUE,
  recursive = TRUE
)


# 1. CREATE THE TBOX-LIKE DATA FRAME ###########################################

# N.B. The workflow used to build the Tbox-like data set is structured
# differently than that used for the Obox-like data set.
# Nonetheless, in the Tbox workflow, both the 'for' loop and metadata extraction
# follow box_scores_lba_path, hence the correspondence is preserved unless one
# filters, sorts, or otherwise changes one side independently.

# This script attaches game metadata (to each TOTAL(I)s row of each box scores)
# inside the reading ("for") loop, then creates the Tbox-style data frame.
# This workflow is different than that I first designed, which relied on
# multiple sapply() calls operating over the names of all files.

# To exploit this, the intended sequence is:
# For the current item:
#     read and clean its box score
#     extract its TOTALI row
#     split basename(item) into filename components
#     attach those individual metadata values to that row
#     append the enriched row to the combined table

# The robustness benefit of this new approach is that, since each loop iteration
# already provides one path in "item", each row can acquire its identity before
# it is combined with other rows.
# If a problematic file is skipped, its statistics and metadata are skipped too.

# Still, the sapply()-based, outside-the-loop approach remains valid while both
# sequences stay aligned.

# Initialize an empty data frame to store TOTAL(I)s rows of all box scores
tbox_lba_full <- data.frame()

for (item in box_scores_lba_path) {
  box_score <- read.csv(item)
  box_score_clean <- box_score_cleanup(box_score)
  
  # Store the TOTAL(I)s row in a single-row data frame (to attach game metadata)
  # These rows are used to compute statistics in place of players' entries because
  # the former also include team-level statistics (e.g., team's fouls, rebounds,
  # steals, turnovers), which are recorded separately in the 'Squadra' row.
  # The resulting tbox_lba_full data frame features two paired team-level rows for
  # each game (one for each opponent).
  # This game-level pairing also provides a basis to prepare Obox-like data.
  tbox_lba_totals <- box_score_clean[nrow(box_score_clean), ]
  
  # The retained row is labelled TOTALI, however, it lacks the info needed to
  # connect it to its opponent.
  # These information can be easily retrieved from each file name.
  # Useful game metadata could include the following:
  # Round | Round Game | Date | Side | Team | game statistics…
  
  # Store file names (split by "_") in a list of character vectors.
  # basename() removes all the path up to and including the last path separator.
  # strsplit() splits the elements of a character vector into substrings (i.e.,
  # a list of character vectors).
  # Most notably, strsplit() returns one list element per (one) input string.
  # Consequently, splitting one file name returns a list of length one, hence
  # the final "[[1]]" (which selects the only element of the list).
  team_split_file_name <- strsplit(basename(item), split = "_")[[1]]
  
  # Extract game metadata from (each element of) the "team_split_file_name"
  # list, and collect each metadata type in a distinct character vector
  
  team_game_round <- team_split_file_name[1]
  team_game <- team_split_file_name[2]
  team_game_date <- team_split_file_name[3]
  team_side <- str_to_sentence(team_split_file_name[4])
  team_name <- str_to_sentence(sub("\\.csv$", "",
                                   team_split_file_name[5]))
  
  # Remove the 'Player' column (whose value is "TOTALI") from tbox_lba_totals,
  # and attach game metadata by adding one column for each game metadata type
  tbox_lba_totals <- tbox_lba_totals %>%
    select(-Player) %>%
    mutate(Team = team_name, .before = PTS) %>%
    mutate(Side = team_side, .before = Team) %>%
    mutate(Date = as.Date(team_game_date, format="%Y%m%d"), .before = Side) %>%
    mutate(Game = team_game, .before = Date) %>%
    mutate(Round = team_game_round, .before = Game)
  
  # Store TOTAL(I)s rows of all box scores in a single data frame.
  # These rows are used to compute statistics in place of players' rows because
  # the former also include team-level statistics (e.g., team's fouls, rebounds,
  # steals, turnovers), which are recorded separately in the 'Squadra' row.
  # The resulting tbox_lba_full data frame features two paired team-level rows
  # for each game (one for each opponent).
  # This game-level pairing also provides a basis to prepare Obox-like data.
  tbox_lba_full <- rbind(tbox_lba_full, tbox_lba_totals)
  
  # Remove whatever is no longer needed
  rm(box_score, box_score_clean, item, team_split_file_name, team_game_round,
     team_game, team_game_date, team_side, team_name, tbox_lba_totals)
}

# Fix some team names appropriately
tbox_lba_full$Team <- replace_values(tbox_lba_full$Team, "Bcroma" ~ "BC Roma",
                                     "Cantu" ~ "Cantù",
                                     "Reggio" ~ "Reggio Emilia",
                                     "Maxima" ~ "Maxima Roma")

# Group by "Round" and "Game" the rows identifying a given game to compute each
# opponent's points and each row’s (i.e., game's) margin, and determine the
# outcome of the game (i.e., win ["W"] or loss ["L"]) for each team.
tbox_lba_full <- tbox_lba_full %>%
  group_by(Round, Game) %>%
  mutate(OppPTS = sum(PTS) - PTS, .after = PTS) %>%
  mutate(Margin = PTS - OppPTS, .after = OppPTS) %>%
  mutate(Outcome = ifelse(Margin > 0, "W", "L"), .after = Margin) %>%
  as.data.frame()
# The combined use of "Round" and "Game" acts as a game identifier, given that
# each unique combination of "Round" and "Game" is a composite key.
# Additionally, if one added "Season" and/or "Competition" columns, these would
# have to be included in the extended key as well.
# In contrast, including 'Team' (or 'Side') in this grouping would separate the
# two rows identifying a selected game.

# Group by "Team" to aggregate all game-level rows pertaining to a given team
# into a team-level (Tbox-like) summary.
# In other words, for each "Team"-defined group, create the variables of Tbox.
tbox_lba <- tbox_lba_full %>%
  group_by(Team) %>%
  summarise(GP = n(), MIN = sum(round(MIN/5)),
            PTS = sum(PTS),
            W = sum(Outcome == "W"), L = sum(Outcome == "L"),
            P2M = sum(FG2M), P2A = sum(FG2A), P2p = (P2M / P2A) * 100,
            P3M = sum(P3M), P3A = sum(P3A), P3p = (P3M / P3A) * 100,
            FTM = sum(FTM), FTA = sum(FTA), FTp = (FTM / FTA) * 100,
            OREB = sum(OREB), DREB = sum(DREB), AST = sum(AST),
            TOV = sum(TOV), STL = sum(STL), BLK = sum(BLK),
            PF = sum(PF), PM = sum(Margin)) %>%
  as.data.frame()


# 2. CREATE THE OBOX-LIKE DATA FRAME ###########################################

# The Obox-like data set is not simply a season-total table of every other team.
# Indeed each (team's) row must list the combined statistics of the opponents in
# their games against that team itself.
# Additionally, both the Tbox- and Obox-like data sets must refer to the same
# teams in the same order.
# Matching them by team identity before analysis is therefore essential.

# Group by the columns identifying a given game to compute each opponent's stats
obox_lba_full <- tbox_lba_full %>%
  group_by(Round, Game) %>%
  mutate(OppMIN = sum(MIN) - MIN, .before = SF) %>%
  mutate(
    OppP2M = sum(FG2M) - FG2M,
    OppP2A = sum(FG2A) - FG2A,
    OppP2p = (OppP2M / OppP2A) * 100,
    .before = SC) %>%
  mutate(
    OppP3M = sum(P3M) - P3M,
    OppP3A = sum(P3A) - P3A,
    OppP3p = (OppP3M / OppP3A) * 100,
    .before = FTM) %>%
  mutate(
    OppFTM = sum(FTM) - FTM,
    OppFTA = sum(FTA) - FTA,
    OppFTp = (OppFTM / OppFTA) * 100,
    .before = OREB) %>%
  mutate(
    OppOREB = sum(OREB) - OREB,
    OppDREB = sum(DREB) - DREB,
    .before = BLK) %>%
  mutate(OppAST = sum(AST) - AST, .before = `League Rating`) %>%
  mutate(OppTOV = sum(TOV) - TOV, .before = AST) %>%
  mutate(OppSTL = sum(STL) - STL, .before = AST) %>%
  mutate(OppBLK = sum(BLK) - BLK, .before = TOV) %>%
  mutate(OppPF = sum(PF) - PF, .before = FG2M) %>%
  mutate(OppMargin = sum(Margin) - Margin, .before = Outcome) %>%
  as.data.frame()

# Group by "Team" to aggregate all game-level rows into an opponent-level
# ('Obox'-like) summary.
# In other words, for each "Team"-defined group, create the variables of Obox.
obox_lba <- obox_lba_full %>%
  group_by(Team) %>%
  summarise(GP = n(), MIN = sum(round(OppMIN/5)),
            PTS = sum(OppPTS),
            W = sum(Outcome == "L"), L = sum(Outcome == "W"),
            P2M = sum(OppP2M), P2A = sum(OppP2A), P2p = (P2M / P2A) * 100,
            P3M = sum(OppP3M), P3A = sum(OppP3A), P3p = (P3M / P3A) * 100,
            FTM = sum(OppFTM), FTA = sum(OppFTA), FTp = (FTM / FTA) * 100,
            OREB = sum(OppOREB), DREB = sum(OppDREB), AST = sum(OppAST),
            TOV = sum(OppTOV), STL = sum(OppSTL), BLK = sum(OppBLK),
            PF = sum(OppPF), PM = sum(Margin)) %>%
  as.data.frame()
# Please note that, given that "W" and "L" columns must describe the opponents'
# results, a given team's win means an opponent's loss, and vice versa.
# Additionally, values in the "PM" column for a given team retain the sign of
# the respective values in the "Margin" column.


# 3. CREATE THE PBOX-LIKE DATA FRAME ###########################################

# Unlike obox_lba, the Pbox-like data frame cannot be reconstructed from
# tbox_lba, given that the latter does not include player-level details.
# To create the Pbox-like data frame, one therefore needs to work over each box
# score file, prior to cleaning it via box_score_clean().

# The intended sequence is:
# For the current item:
#     read and clean its box score
#     exclude its Squadra and TOTALI rows
#     (clean players' names: can I do it later?)
#     split basename(item) into file name components
#     attach those individual metadata values to every player-level row
#     append the enriched player-level row to the combined table

# Initialize an empty data frame to store players' entries from all box scores
pbox_lba_full <- data.frame()

for (item in box_scores_lba_path) {
  box_score <- read.csv(item)
  box_score_clean <- box_score_cleanup(box_score)
  
  # Retain player-game entries only
  pbox_lba_players <- box_score_clean[1:(nrow(box_score_clean) - 2), ]
  
  # Store file names (split by "_") in a (list of) character vectors
  player_split_file_name <- strsplit(basename(item), split = "_")[[1]]
  
  # Extract game metadata from (each element of) the "player_split_file_name"
  # list, and collect each metadata type in a distinct character vector
  
  player_game_round <- player_split_file_name[1]
  player_game <- player_split_file_name[2]
  player_game_date <- player_split_file_name[3]
  player_side <- str_to_sentence(player_split_file_name[4])
  player_team_name <- str_to_sentence(sub("\\.csv$", "",
                                          player_split_file_name[5]))
  
  # Attach game metadata to (player-level) box scores' rows by adding one column
  # for each game metadata type.
  # Each mutate() expression recycles a single game metadata value across the
  # rows of the respective (player-level) box score.
  pbox_lba_players <- pbox_lba_players %>%
    mutate(Side = player_side, .before = PTS) %>%
    mutate(Date = as.Date(player_game_date, format = "%Y%m%d"),
           .before = Side) %>%
    mutate(Game = player_game, .before = Date) %>%
    mutate(Round = player_game_round, .before = Game) %>%
    mutate(Team = player_team_name, .before = Round)
  
  # Combine player-game rows from all box scores
  pbox_lba_full <- bind_rows(pbox_lba_full, pbox_lba_players)
  
  # Remove whatever is not needed anymore
  rm(box_score, box_score_clean, item, pbox_lba_players, player_split_file_name,
     player_game_round, player_game, player_game_date, player_side,
     player_team_name)
}

# Fix some team names appropriately
pbox_lba_full$Team <- replace_values(pbox_lba_full$Team, "Bcroma" ~ "BC Roma",
                                     "Cantu" ~ "Cantù",
                                     "Reggio" ~ "Reggio Emilia",
                                     "Maxima" ~ "Maxima Roma")

# Remove possible leading and/or trailing whitespace from players' names
pbox_lba_full$Player <- trimws(pbox_lba_full$Player)

# Remove the leading jersey number and separator.
# This is critical to ensure the group_by() step does not treat the same player
# as two separate ones.
# '^[0-9]+' restricts the removal to characters starting with one or more digits
# (i.e., the jersey-number prefix).
# '[[:space:]]*' matches zero or more white space characters
pbox_lba_full$Player <- sub("^[0-9]+[[:space:]]*-[[:space:]]*", "",
                            pbox_lba_full$Player)

# Remove a trailing T1, T2, or FL marker.
# '(T1|T2|FL)$' restricts the removal to characters ending with any foul marker.
pbox_lba_full$Player <- sub("[[:space:]]*(T1|T2|FL)$", "", pbox_lba_full$Player)

# Group by "Team" and "Player" to aggregate data into a player-level
# (Pbox-like) summary.
# In other words, for each "Team"- and "Player"-defined group, create the
# variables of Pbox.
pbox_lba <- pbox_lba_full %>%
  group_by(Team, Player) %>%
  summarise(GP = sum(MIN > 0), MIN = sum(MIN), PTS = sum(PTS),
            P2M = sum(FG2M), P2A = sum(FG2A),
            P2p = ifelse(P2A == 0, 0, (P2M / P2A) * 100),
            P3M = sum(P3M), P3A = sum(P3A),
            P3p = ifelse(P3A == 0, 0, (P3M / P3A) * 100),
            FTM = sum(FTM), FTA = sum(FTA),
            FTp = ifelse(FTA == 0, 0, (FTM / FTA) * 100),
            OREB = sum(OREB), DREB = sum(DREB), AST = sum(AST),
            TOV = sum(TOV), STL = sum(STL), BLK = sum(BLK),
            PF = sum(PF), PM = sum(`+/-`)) %>%
  arrange(Team, desc(GP), desc(MIN)) %>%
  relocate(Team, Player, .before = GP) %>%
  as.data.frame()
# The "Team" column is also included in the group_by() expression because a
# player’s performances for different clubs should not automatically be combined
# into a single row.
# Additionally, when computing shooting percentages, an ifelse() expression is
# used to assign a value of 0(%) to players with no attempts.
# Furthermore, for each team, the arrange() expression sorts player-level rows
# based on decreasing values of games played and minutes.
# Last, the relocate() expression places "Team" and "Player" columns as first
# and second, respectively.

# A clear, correct definition of GP is critical, given that box scores
# frequently include players with zero minutes played.
# Consequently, using "GP = n()" would count these players' presence in a box
# score, even though they did not enter the game.
# Indeed n() just returns the number of recorded player-game rows.
# It is also worth mentioning that in LBA box scores, minutes are rounded to
# whole numbers, and MIN == 0 is used only for player who did not enter a game.
# For instance, players who appeared in a game very briefly (e.g., less than one
# whole minute) are nonetheless assigned a value of 1 in the "MIN" column.
# In light of this, using "GP = sum(MIN > 0)" may reliably discriminate between
# players who did enter the game and those who didn't (in one or more games).
# Given that R treats TRUE as 1 and FALSE as 0 when summing logical values, this
# directly counts the games with positive recorded minute values.
