# Data Preparation and Input Datasets

This folder contains six analysis-ready CSVs from the first nine rounds of the 2026/2027 Lega Basket Serie A regular season. The preparation script converts LBA team box scores into team, opponent, and player tables that follow BasketballAnalyzeR’s `Tbox`, `Obox`, and `Pbox` conventions.

[Back to repository overview](../README.md)

## Contents

| File or group | Purpose |
|---|---|
| [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) | Cleans raw box scores and creates the six data frames. |
| `tbox_lba.csv`, `obox_lba.csv`, `pbox_lba.csv` | Team, opponent, and player totals across the nine rounds. |
| `tbox_lba_full.csv`, `obox_lba_full.csv`, `pbox_lba_full.csv` | Team-game, paired team-game, and player-game records. |

## Source and workflow

The project’s acquisition notes point to the [official LBA calendar](https://www.legabasket.it/calendario). They describe importing each fixture’s home and away box-score tables into separate Excel worksheets using **Data > Get & Transform Data > From Web**, then saving one CSV per team.

- **File layout:** Store exactly two CSVs per fixture in nested round and game directories. Use `RO_G_YYYYMMDD_SIDE_TEAM.csv`, with a two-digit round, a game identifier within the round, `home` or `away`, and a consistent team label without underscores.
- **Box-score cleanup:** Drop the two category-label rows, rename the 27 columns, and convert everything except `Player` and `SF` to numeric. The full-table dictionaries use the actual exported names (for example, `FG2M`, `FG2A`, and `FG2%`) and show the original LBA label when applicable.
- **Team and opponent tables:** Take each `TOTALI` row and attach metadata parsed from its filename. Pair the two team rows by `Round` and `Game` to calculate points allowed, margins, results, and other opponent statistics. Aggregate by team to create `tbox_lba` and `obox_lba`.
- **Player tables:** Keep player rows, remove jersey-number prefixes and trailing foul markers, and aggregate by team and player. Count an appearance only if recorded minutes are positive, even though the full file retains zero-minute entries.

## Dependencies and usage

The preparation script uses `dplyr` and `stringr`. To rebuild the data, supply your own raw exports and pass their local directory to `list.files(path = ...)`; the raw box-score folder is not distributed here. The script creates six R objects but does not write them to disk, so export each object separately with `write.csv(..., row.names = FALSE)` if you rebuild the CSVs.

The analysis scripts can use the six prepared CSVs without rerunning data preparation. In those scripts, replace each `read.csv()` placeholder with the real local path to its CSV.

## Data dictionaries

The six tables below define every column in the corresponding CSV, in file order. No CSV data rows are reproduced here.

### `tbox_lba.csv`: Team totals

One row per team (16 rows). The counting statistics are totals across rounds 1–9.

| Column | Description |
|---|---|
| `Team` | Standardised name of the team in this row. |
| `GP` | Number of games played by the team. |
| `MIN` | Elapsed team minutes across all fixtures, calculated by dividing each team-game minutes total by five, rounding, then summing. |
| `PTS` | Points scored. |
| `W` | Number of wins by the team. |
| `L` | Number of losses by the team. |
| `P2M` | Two-point field goals made. |
| `P2A` | Two-point field goals attempted. |
| `P2p` | Two-point field-goal percentage (100 × `P2M` / `P2A`). |
| `P3M` | Three-point field goals made. |
| `P3A` | 3-point field goals attempted. |
| `P3p` | Three-point field-goal percentage (100 × `P3M` / `P3A`). |
| `FTM` | Free throws made. |
| `FTA` | Free throws attempted. |
| `FTp` | Free-throw percentage (100 × `FTM` / `FTA`). |
| `OREB` | Offensive rebounds. |
| `DREB` | Defensive rebounds. |
| `AST` | Assists. |
| `TOV` | Turnovers recorded. |
| `STL` | Steals credited. |
| `BLK` | Blocks credited. |
| `PF` | Personal fouls committed. |
| `PM` | Sum of the team’s game margins (points scored minus points conceded). |

### `obox_lba.csv`: Opponents’ totals against each team

One row per focal team (16 rows). Counts and shooting percentages describe its opponents only in their games against it. The team key and ordering match `tbox_lba.csv`, while `PM` still uses the focal team’s sign.

| Column | Description |
|---|---|
| `Team` | Focal team whose opponents are being summarised; not an individual opponent’s name. |
| `GP` | Number of games played against the focal team. |
| `MIN` | Elapsed team minutes across all fixtures, calculated by dividing each opponent’s team-game minutes total by five, rounding, then summing. |
| `PTS` | Points scored by opponents against the focal team (points conceded by the focal team). |
| `W` | Opponent wins against the focal team (focal team losses). |
| `L` | Opponent losses against the focal team (focal team wins). |
| `P2M` | Two-point field goals made by opponents against the focal team. |
| `P2A` | Two-point field goals attempted by opponents against the focal team. |
| `P2p` | Two-point field-goal percentage (100 × `P2M` / `P2A`). |
| `P3M` | Three-point field goals made by opponents against the focal team. |
| `P3A` | Three-point field goals attempted by opponents against the focal team. |
| `P3p` | Three-point field-goal percentage (100 × `P3M` / `P3A`). |
| `FTM` | Free throws made by opponents against the focal team. |
| `FTA` | Free throws attempted by opponents against the focal team. |
| `FTp` | Free-throw percentage (100 × `FTM` / `FTA`). |
| `OREB` | Offensive rebounds credited to opponents against the focal team. |
| `DREB` | Defensive rebounds credited to opponents against the focal team. |
| `AST` | Assists credited to opponents against the focal team. |
| `TOV` | Turnovers recorded by opponents against the focal team. |
| `STL` | Steals credited to opponents against the focal team. |
| `BLK` | Blocks credited to opponents against the focal team. |
| `PF` | Personal fouls committed by opponents against the focal team. |
| `PM` | Cumulative points scored minus points conceded from the focal team’s perspective, matching the sign in `tbox_lba.csv`. |

### `pbox_lba.csv`: Player totals by club

One row per `Team`–`Player` combination (244 rows). If a player appears for two clubs, their contributions are kept separate. `GP` counts games with positive recorded minutes; zero-attempt shooting percentages are set to zero.

| Column | Description |
|---|---|
| `Team` | Standardised name of the team in this row. |
| `Player` | Cleaned player name, with jersey-number prefixes and trailing foul markers removed. |
| `GP` | Games played for the listed team, counted as player rows where `MIN > 0`. |
| `MIN` | Sum of the player’s recorded minutes for the listed team. |
| `PTS` | Points scored. |
| `P2M` | Two-point field goals made. |
| `P2A` | Two-point field goals attempted. |
| `P2p` | Two-point field-goal percentage (100 × `P2M` / `P2A`). |
| `P3M` | Three-point field goals made. |
| `P3A` | 3-point field goals attempted. |
| `P3p` | Three-point field-goal percentage (100 × `P3M` / `P3A`). |
| `FTM` | Free throws made. |
| `FTA` | Free throws attempted. |
| `FTp` | Free-throw percentage (100 × `FTM` / `FTA`). |
| `OREB` | Offensive rebounds. |
| `DREB` | Defensive rebounds. |
| `AST` | Assists. |
| `TOV` | Turnovers recorded. |
| `STL` | Steals credited. |
| `BLK` | Blocks credited. |
| `PF` | Personal fouls committed. |
| `PM` | Sum of the player’s game-level plus-minus values for the listed team. |

### `tbox_lba_full.csv`: Team-game box scores

One row per team per fixture (144 rows). Each fixture contributes two `TOTALI` rows, and `Round` plus `Game` identifies the fixture.

| Column | Description | Original LBA label |
|---|---|---|
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV). | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams. Use with `Round`. | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format. | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`). | (derived) |
| `Team` | Standardised name of the team in this row. | (derived) |
| `PTS` | Points scored. | `Pun` |
| `OppPTS` | Points scored by the opposing team in the fixture. | (derived) |
| `Margin` | Focal team’s points scored minus points allowed (`PTS − OppPTS`). | (derived) |
| `Outcome` | Focal team’s result (`W` for win or `L` for loss). | (derived) |
| `MIN` | Total player minutes recorded for the focal team in the fixture, before dividing by five. | `Min` |
| `SF` | Starting-five field retained from the totals row; `-` is not applicable. | `SF` |
| `PF` | Personal fouls recorded for the focal team. | `Falli - C` |
| `PFD` | Fouls drawn by the focal team. | `Falli - S` |
| `FG2M` | Two-point field goals made. | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted. | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score. | `Tiri da 2 - %` |
| `SC` | Dunks made. | `SC` |
| `P3M` | Three-point field goals made. | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted. | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score. | `Tiri da 3 - %` |
| `FTM` | Free throws made. | `Tiri Liberi - R` |
| `FTA` | Free throws attempted. | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score. | `Tiri Liberi - %` |
| `OREB` | Offensive rebounds. | `Rimbalzi - O` |
| `DREB` | Defensive rebounds. | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score. | `Rimbalzi - T` |
| `BLK` | Blocks credited. | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender. | `Stoppate - S` |
| `TOV` | Turnovers recorded. | `Palle - P` |
| `STL` | Steals credited. | `Palle - R` |
| `AST` | Assists. | `ASS` |
| `League Rating` | LBA box-score evaluation value for the team’s totals row. | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source; not the possession-based `ORtg` computed in the analysis. | `Valutazione - OER` |
| `+/-` | Source plus-minus field. For a player it is the score differential while on the court; on team totals it is retained as exported, not used for game margin. | `Valutazione - +/-` |

### `obox_lba_full.csv`: Paired team-game box scores

One row per focal team per fixture (144 rows). Unprefixed stats describe the team in `Team`; `Opp` columns describe its opponent from the other row in the same fixture.

| Column | Description | Original LBA label |
|---|---|---|
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV). | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams. Use with `Round`. | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format. | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`). | (derived) |
| `Team` | Standardised name of the team in this row. | (derived) |
| `PTS` | Points scored. | `Pun` |
| `OppPTS` | Points scored by the opposing team in the fixture. | (derived) |
| `Margin` | Focal team’s points scored minus points allowed (`PTS − OppPTS`). | (derived) |
| `OppMargin` | Opponent’s scoring margin, the negative of `Margin`. | (derived) |
| `Outcome` | Focal team’s result (`W` for win or `L` for loss). | (derived) |
| `MIN` | Total player minutes recorded for the focal team in the fixture, before dividing by five. | `Min` |
| `OppMIN` | Sum of the opposing team’s player minutes in the fixture. | (derived) |
| `SF` | Starting-five field retained from the totals row; `-` is not applicable. | `SF` |
| `PF` | Personal fouls recorded for the focal team. | `Falli - C` |
| `PFD` | Fouls drawn by the focal team. | `Falli - S` |
| `OppPF` | Personal fouls committed by the opposing team. | (derived) |
| `FG2M` | Two-point field goals made. | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted. | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score. | `Tiri da 2 - %` |
| `OppP2M` | Two-point field goals made by the opposing team. | (derived) |
| `OppP2A` | Two-point field goals attempted by the opposing team. | (derived) |
| `OppP2p` | Opposing team’s two-point field-goal percentage (100 × `OppP2M` / `OppP2A`). | (derived) |
| `SC` | Dunks made. | `SC` |
| `P3M` | Three-point field goals made. | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted. | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score. | `Tiri da 3 - %` |
| `OppP3M` | Three-point field goals made by the opposing team. | (derived) |
| `OppP3A` | Three-point field goals attempted by the opposing team. | (derived) |
| `OppP3p` | Opposing team’s three-point field-goal percentage (100 × `OppP3M` / `OppP3A`). | (derived) |
| `FTM` | Free throws made. | `Tiri Liberi - R` |
| `FTA` | Free throws attempted. | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score. | `Tiri Liberi - %` |
| `OppFTM` | Free throws made by the opposing team. | (derived) |
| `OppFTA` | Free throws attempted by the opposing team. | (derived) |
| `OppFTp` | Opposing team’s free-throw percentage (100 × `OppFTM` / `OppFTA`). | (derived) |
| `OREB` | Offensive rebounds. | `Rimbalzi - O` |
| `DREB` | Defensive rebounds. | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score. | `Rimbalzi - T` |
| `OppOREB` | Offensive rebounds credited to the opposing team. | (derived) |
| `OppDREB` | Defensive rebounds credited to the opposing team. | (derived) |
| `BLK` | Blocks credited. | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender. | `Stoppate - S` |
| `OppBLK` | Blocks credited to the opposing team. | (derived) |
| `TOV` | Turnovers recorded. | `Palle - P` |
| `STL` | Steals credited. | `Palle - R` |
| `OppTOV` | Turnovers recorded for the opposing team. | (derived) |
| `OppSTL` | Steals credited to the opposing team. | (derived) |
| `AST` | Assists. | `ASS` |
| `OppAST` | Assists credited to the opposing team. | (derived) |
| `League Rating` | LBA box-score evaluation value for the team’s totals row. | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source; not the possession-based `ORtg` computed in the analysis. | `Valutazione - OER` |
| `+/-` | Source plus-minus field. For a player it is the score differential while on the court; on team totals it is retained as exported, not used for game margin. | `Valutazione - +/-` |

### `pbox_lba_full.csv`: Player-game box scores

One row per listed player per team per fixture (1,697 rows). Zero-minute player entries are retained, but the `Squadra` and `TOTALI` rows are excluded.

| Column | Description | Original LBA label |
|---|---|---|
| `Player` | Cleaned player name, with jersey-number prefixes and trailing foul markers removed. | `Giocatore` |
| `Team` | Standardised name of the team in this row. | (derived) |
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV). | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams. Use with `Round`. | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format. | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`). | (derived) |
| `PTS` | Points scored. | `Pun` |
| `MIN` | Player’s recorded minutes in the fixture, in whole minutes. | `Min` |
| `SF` | Starting-five flag: `✓` denotes a manually marked starter; blank is unmarked. | `SF` |
| `PF` | Personal fouls committed. | `Falli - C` |
| `PFD` | Personal fouls drawn. | `Falli - S` |
| `FG2M` | Two-point field goals made. | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted. | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score. | `Tiri da 2 - %` |
| `SC` | Dunks made. | `SC` |
| `P3M` | Three-point field goals made. | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted. | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score. | `Tiri da 3 - %` |
| `FTM` | Free throws made. | `Tiri Liberi - R` |
| `FTA` | Free throws attempted. | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score. | `Tiri Liberi - %` |
| `OREB` | Offensive rebounds. | `Rimbalzi - O` |
| `DREB` | Defensive rebounds. | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score. | `Rimbalzi - T` |
| `BLK` | Blocks credited. | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender. | `Stoppate - S` |
| `TOV` | Turnovers recorded. | `Palle - P` |
| `STL` | Steals credited. | `Palle - R` |
| `AST` | Assists. | `ASS` |
| `League Rating` | LBA box-score evaluation value, as reported in the source. | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source; not the possession-based `ORtg` computed in the analysis. | `Valutazione - OER` |
| `+/-` | Source plus-minus field. For a player it is the score differential while on the court; on team totals it is retained as exported, not used for game margin. | `Valutazione - +/-` |

## Original R script comments

The sections below reproduce every comment in [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) in source order, including inline annotations and commented-out code. Some comments record draft alternatives or use older labels; the workflow and usage notes above describe the supplied files.

<details>
<summary>Introduction (lines 1–3)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L1-L3). The excerpts omit executable lines.

```text
# The following R code cleans up and prepares data to be analyzed using the
# BasketballAnalyzeR package, starting from box scores of games played during 
# the 2026/2027 regular season of the Lega Basket Serie A (LBA) championship.
```

</details>

<details>
<summary>Note for the main README (lines 6–13)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L6-L13). The excerpts omit executable lines.

```text
# Note for the main README #####################################################

# N.B. Running 'RNGkind(sample.kind = "Rounding")' (which sets the Random Number
# Generator [RNG] state for random number generation in R) is required to
# replicate the figures included in the book, as per BasketballAnalyzeR's
# recommendation.
# However, this is not strictly required to reproduce the analyses presented in
# this script.
```

</details>

<details>
<summary>Notes (lines 16–147)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L16-L147). The excerpts omit executable lines.

```text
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
```

</details>

<details>
<summary>Setup (lines 149–169)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L149-L169). The excerpts omit executable lines.

```text
# Setup ########################################################################

# Load all required packages

# Store all file paths of all box scores of interest in a character vector.
# Replace the file path supplied to the 'path' argument with a real one
```

</details>

<details>
<summary>1. CREATE THE TBOX-LIKE DATA FRAME (lines 178–296)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L178-L296). The excerpts omit executable lines.

```text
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

  # Store the TOTAL(I)s row in a single-row data frame (to attach game metadata)
  # These rows are used to compute statistics in place of players' entries because
  # the former also include team-level statistics (e.g., team's fouls, rebounds,
  # steals, turnovers), which are recorded separately in the 'Squadra' row.
  # The resulting tbox_lba_full data frame features two paired team-level rows for
  # each game (one for each opponent).
  # This game-level pairing also provides a basis to prepare Obox-like data.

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

  # Extract game metadata from (each element of) the "team_split_file_name"
  # list, and collect each metadata type in a distinct character vector

  # Remove the 'Player' column (whose value is "TOTALI") from tbox_lba_totals,
  # and attach game metadata by adding one column for each game metadata type

  # Store TOTAL(I)s rows of all box scores in a single data frame.
  # These rows are used to compute statistics in place of players' rows because
  # the former also include team-level statistics (e.g., team's fouls, rebounds,
  # steals, turnovers), which are recorded separately in the 'Squadra' row.
  # The resulting tbox_lba_full data frame features two paired team-level rows
  # for each game (one for each opponent).
  # This game-level pairing also provides a basis to prepare Obox-like data.

  # Remove whatever is no longer needed

# Fix some team names appropriately

# Group by "Round" and "Game" the rows identifying a given game to compute each
# opponent's points and each row’s (i.e., game's) margin, and determine the
# outcome of the game (i.e., win ["W"] or loss ["L"]) for each team.

# The combined use of "Round" and "Game" acts as a game identifier, given that
# each unique combination of "Round" and "Game" is a composite key.
# Additionally, if one added "Season" and/or "Competition" columns, these would
# have to be included in the extended key as well.
# In contrast, including 'Team' (or 'Side') in this grouping would separate the
# two rows identifying a selected game.

# Group by "Team" to aggregate all game-level rows pertaining to a given team
# into a team-level (Tbox-like) summary.
# In other words, for each "Team"-defined group, create the variables of Tbox.
```

</details>

<details>
<summary>2. CREATE THE OBOX-LIKE DATA FRAME (lines 311–369)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L311-L369). The excerpts omit executable lines.

```text
# 2. CREATE THE OBOX-LIKE DATA FRAME ###########################################

# The Obox-like data set is not simply a season-total table of every other team.
# Indeed each (team's) row must list the combined statistics of the opponents in
# their games against that team itself.
# Additionally, both the Tbox- and Obox-like data sets must refer to the same
# teams in the same order.
# Matching them by team identity before analysis is therefore essential.

# Group by the columns identifying a given game to compute each opponent's stats

# Group by "Team" to aggregate all game-level rows into an opponent-level
# ('Obox'-like) summary.
# In other words, for each "Team"-defined group, create the variables of Obox.

# Please note that, given that "W" and "L" columns must describe the opponents'
# results, a given team's win means an opponent's loss, and vice versa.
# Additionally, values in the "PM" column for a given team retain the sign of
# the respective values in the "Margin" column.
```

</details>

<details>
<summary>3. CREATE THE PBOX-LIKE DATA FRAME (lines 372–495)</summary>

[View in the R script](00_data_preparation/00_data_preparation.R#L372-L495). The excerpts omit executable lines.

```text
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

  # Retain player-game entries only

  # Store file names (split by "_") in a (list of) character vectors

  # Extract game metadata from (each element of) the "player_split_file_name"
  # list, and collect each metadata type in a distinct character vector

  # Attach game metadata to (player-level) box scores' rows by adding one column
  # for each game metadata type.
  # Each mutate() expression recycles a single game metadata value across the
  # rows of the respective (player-level) box score.

  # Combine player-game rows from all box scores

  # Remove whatever is not needed anymore

# Fix some team names appropriately

# Remove possible leading and/or trailing whitespace from players' names

# Remove the leading jersey number and separator.
# This is critical to ensure the group_by() step does not treat the same player
# as two separate ones.
# '^[0-9]+' restricts the removal to characters starting with one or more digits
# (i.e., the jersey-number prefix).
# '[[:space:]]*' matches zero or more white space characters

# Remove a trailing T1, T2, or FL marker.
# '(T1|T2|FL)$' restricts the removal to characters ending with any foul marker.

# Group by "Team" and "Player" to aggregate data into a player-level
# (Pbox-like) summary.
# In other words, for each "Team"- and "Player"-defined group, create the
# variables of Pbox.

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
```

</details>
