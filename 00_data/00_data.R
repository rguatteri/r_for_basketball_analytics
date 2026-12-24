# The following R code cleans up and prepares data to be analyzed using the
# BasketballAnalyzeR package, starting from box scores of games played during 
# the 2026/2027 regular season of the Lega Basket Serie A (LBA) championship.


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
  path = "path/to/r_for_basketball_analytics/00_box_scores/",
  pattern = "^[0-9]{2}_.*\\.csv$",
  full.names = TRUE,
  recursive = TRUE
)

# Initialize an empty list to store all tables
list_tables <- list()

# Output: tables (replace these paths with real ones)
path_tables <- c(
  "path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba_full.csv",
  "path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv",
  "path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba_full.csv",
  "path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv",
  "path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba_full.csv",
  "path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba.csv")


# 1. CREATE THE TBOX-LIKE DATA FRAME ###########################################

# N.B. The workflow used to build the Tbox-like data set is structured
# differently than that used for the Obox-like data set.
# Nonetheless, in the Tbox workflow, both the 'for' loop and metadata extraction
# follow box_scores_lba_path, hence the correspondence is preserved unless one
# filters, sorts, or otherwise changes one side independently.

# Initialize an empty data frame to store TOTAL(I)s rows of all box scores
tbox_lba_full <- data.frame()

for (item in box_scores_lba_path) {
  box_score <- read.csv(item)
  box_score_clean <- box_score_cleanup(box_score)
  
  # Store the TOTAL(I)s row in a single-row data frame (to attach game metadata)
  tbox_lba_totals <- box_score_clean[nrow(box_score_clean), ]
  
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
  
  # Store TOTAL(I)s rows of all box scores in a single data frame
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

list_tables[[1]] <- tbox_lba_full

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

list_tables[[2]] <- tbox_lba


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

list_tables[[3]] <- obox_lba_full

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

list_tables[[4]] <- obox_lba


# 3. CREATE THE PBOX-LIKE DATA FRAME ###########################################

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
# '[[:space:]]*' matches zero or more white space characters.
pbox_lba_full$Player <- sub("^[0-9]+[[:space:]]*-[[:space:]]*", "",
                            pbox_lba_full$Player)

# Remove a trailing T1, T2, FL, or GD marker.
# '(T1|T2|FL|GD)$' restricts the removal to characters ending with any foul
# marker.
pbox_lba_full$Player <- sub("[[:space:]]*(T1|T2|FL|GD)$", "",
                            pbox_lba_full$Player)

list_tables[[5]] <- pbox_lba_full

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
# When computing shooting percentages, an ifelse() expression is used to assign
# a value of 0(%) to players with no attempts.
# Furthermore, for each team, the arrange() expression sorts player-level rows
# based on decreasing values of games played and minutes.
# Last, the relocate() expression places "Team" and "Player" columns as first
# and second, respectively.

list_tables[[6]] <- pbox_lba


# 4. SAVE TABLES AS CSVs #######################################################

# Save tables as CSVs
for (i in 1:length(list_tables)) {
  write.csv(list_tables[[i]], path_tables[i], row.names = FALSE)
  rm(i)
}

# Optional cleanup
rm(list_tables, box_scores_lba_path, path_tables, box_score_cleanup)
