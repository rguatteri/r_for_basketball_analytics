# Data Preparation and Input Datasets

This folder contains six analysis-ready CSVs that follow `BasketballAnalyzeR`’s `Tbox`, `Obox`, and `Pbox` conventions. These data sets were constructed via the [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) preparation script, starting from the box scores of all games played over the first nine rounds of the 2026/2027 regular season of the Lega Basket Serie A (LBA) championship.

> ⚠️ [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) is designed for LBA box score CSVs imported to Excel using the acquisition procedure described under the "Input Data and Workflow" section below. It is not a general-purpose parser for arbitrary basketball box scores.

> ⚠️ The data preparation script is provided for documentation purposes mainly: the analysis scripts can use the six prepared CSVs without rerunning [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R). In those scripts, replace each `read.csv()` placeholder with the real local path to its CSV.

## Contents

| File/Group | Purpose |
|---|---|
| [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) | Cleans raw box scores and creates the six data frames |
| `tbox_lba.csv`, `obox_lba.csv`, `pbox_lba.csv` | Team, opponent, and player totals across the nine rounds |
| `tbox_lba_full.csv`, `obox_lba_full.csv`, `pbox_lba_full.csv` | Team-game, paired team-game, and player-game records |

## Dependencies and Usage

[`00_data_preparation.R`](00_data_preparation/00_data_preparation.R) requires `dplyr` and `stringr`. To rebuild the data, supply your own box score CSVs (imported to Excel using the acquisition procedure described under the "Input Data and Workflow" section below) and pass their local directory to `list.files(path = ...)`; the raw box-score folder is not distributed here.

> ⚠️ The script creates six R objects but does not write them to disk, so export each object separately with `write.csv(..., row.names = FALSE)` if you rebuild the CSVs.

## Input Data and Workflow

Box scores where retrieved from the [official LBA calendar](https://www.legabasket.it/calendario), then by navigating to each game played in each round. Each fixture’s home and away box scores were imported into separate Excel worksheets as follows:
1. In Excel, navigate to Data > Get & Transform Data > From Web;
2. Paste the link to the game-level web page in the "From Web" pop-up window, then click "OK";
3. In the "Navigator" pop-up window, select the HTML tables storing the box scores, then click "Load";
4. Load each box score in a distinct worksheet by:
- Hovering onto each table in the lateral "Queries & Connections" pop-up panel;
- Double-clicking and selecting "Load To...";
- In the "Import Data" pop-up window, selecting "Table" (under "Select how you want to view this data in your workbook"), then clicking "OK";
5. Save each worksheet as a distinct CSV file.

### Naming the Imported Box Score CSVs

Each imported box score CSV is supposed to be named using the `RO_G_YYYYMMDD_SIDE_TEAM.csv` format:
1. `RO` is the two-digit Round number (e.g., `01`, `02`, `03`, etc.);
2. `G` indicates the game number within a given round, based on the official LBA calendar; for instance, the first scheduled game of Round 1 is indicated as `01_1`, the second scheduled game of the same round is indicated as `01_2`, and so on; please note that `G` is an identifier assigned within the round and shared by both teams’ files;
3. `YYYYMMDD` indicates the game date in year-month-day format, without separators (e.g., Septmeber 26, 2026 becomes `20260926`);
4. `SIDE` indicates the team side i.e., whether the team is playing at home (`home`) or away (`away`);
5. `TEAM` is a consistent, lowercase team label, without underscores (the latter are used to separate the five file name components).

### Storing the Imported Box Score CSVs

All imported box score CSVs are supposed to be stored in a nested round-and-game directory, including one distinct sub-directory for each round. Each such sub-directory is supposed to store eight directories, one for each game played during a given round (16 teams take part in the 2026/2027 LBA regular season). Eventually, each game directory contains exactly two imported box score CSVs (one each for the home and away teams, respectively).

A schematic representation of this nested structure is displayed below.

```text
box_scores/
  ├── 01/
  │   └── 01_1_20260926_treviso_bcroma/
  │        └── 01_1_20260926_away_bcroma.csv
  |        └── 01_1_20260926_home_treviso.csv
  │   └── 01_2_20260926_venezia_cantu/
  │        └── 01_2_20260926_away_cantu.csv
  |        └── 01_2_20260926_home_venezia.csv
  │   └── 01_3_20260926_reggio_trento/
  │        └── 01_3_20260926_away_trento.csv
  |        └── 01_3_20260926_home_reggio.csv
  │   └── ...
  ├── 02/
  │   └── 02_1_20261003_trento_treviso/
  │        └── 01_1_20261003_away_treviso.csv
  |        └── 01_1_20261003_home_trento.csv
  │   └── 02_2_20261003_napoli_reggio/
  │        └── 01_2_20261003_away_reggio.csv
  |        └── 01_2_20261003_home_napoli.csv
  │   └── 02_3_20261004_bcroma_tortona/
  │        └── 01_3_20261004_away_tortona.csv
  |        └── 01_3_20261004_home_bcroma.csv
  │   └── ...
  ├── ...
```

> ⚠️ The aforementioned directory (named `box_scores/` in the above diagram) is supposed to be dedicated to the 2026/2027 LBA regular season, hence why no `Season` and/or `Competition` information is included in the resulting analysis-ready CSVs.

## The `box_score_cleanup()` Helper Function

Once read in table format, the original LBA box score CSV file features two "extra" rows at the top, listing the names of comprehensive and detailed statistical categories, respectively. To provide a more easily usable data frame format for LBA box scores, a `box_score_cleanup()` helper function is defined. This function expects the following input file structure (once the file is read in table format):
1. 27 columns;
2. The first two rows are category labels (listing the names of comprehensive and detailed statistical categories, respectively);
3. The remaining rows contain a valid box score, with player rows generally following those headers; please note that the number of rows of a box score can vary depending on the number of players a given team registers for a given game (each LBA team can register a maximum of 12 players for a game, however, this number can be lower);
4. One `Squadra` (Team) row and one `TOTALI` (TOTALS) row are expected to be the second-to-last and last row, respectively; the `Squadra` row lists team-level values for selected statistical categories (points, rebounds, fouls, steals, turnovers), while the `TOTALI` row lists cumulative statistics; exactly one `Squadra` row and one `TOTALI` row are expected to exist in an LBA box score.

Here is the definition of the `box_score_cleanup()` helper function:

```r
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
```

Briefly, this function drops the first two category-label rows, renames columns based on the [`official NBA stat glossary`](https://www.nba.com/stats/help/glossary) and the "Data dictionaries" section below, and converts everything except `Player` and `SF` to numeric. Please note that:
1. Columns originally listing numbers are imported as character when reading the input CSV file into table, hence they must be explicitly coverted to numeric to facilitate any further computation; removing the two category-label rows does not automatically change those column types;
2. The `lapply()` call introduces NAs by coercion in the second-to-last row (related to team statistics) in place of "-" values for numeric columns; trying to replace these NAs with "-" would bring the data type of these columns back to character.

> ⚠️ Once imported to a CSV file, an LBA box score lacks information on the starting five. To retain it, one needs to manually tick the entries related to the starters in the `SF` column of the original box score before reading the file in R. Nevertheless, this procedure does not represent a strict requirement for the data cleaning and preparation workflow presented here.

## Creating the Data Sets

To create team-, opponent-, and player-level tables, different approaches are used in [`00_data_preparation.R`](00_data_preparation/00_data_preparation.R). Briefly, the preparation of team- and opponent-level tables encompasses the following steps for each box score:
1. Read and clean the file via `box_score_cleanup()`;
2. Extract the `TOTALI` row;
3. Split the file name into its components;
4. Attach individual metadata values to the `TOTALI` row to connect each team information to the opponent's;
5. Append the enriched row to the combined table;
6. Pair the two team rows by `Round` and `Game` to compute points allowed, margins, results, and other opponent statistics;
7. Aggregate by `Team` to create `tbox_lba` and `obox_lba`.

Please note that:
1. `TOTALI` rows are used to compute statistics in place of players' entries because the former also include team-level statistics (e.g., team's fouls, rebounds, steals, turnovers), which are recorded separately in the `Squadra` row; consequently, `tbox_lba_full` and `obox_lba_full` feature two paired team-level rows for each game (one for each opponent); this game-level pairing provides a basis to prepare opponent-level tables;
2. The combined use of `Round` and `Game` acts as a game identifier, given that each unique combination of `Round` and `Game` is a composite key; if `Season` and/or `Competition` information were added, these would have to be included in the extended key as well; in contrast, including `Team` and/or `Side` in this grouping would separate the two rows identifying a selected game.

> Before committing to this approach, I originally conceived a `sapply()`-based, outside-the-`for`-loop approach, which relied on multiple `sapply()` calls operating over the names of all files to extract games' metadata. Although this can still be a valid approach, the robustness benefit of the `for`-loop-based approach is that, since each loop iteration takes into account one file, each row can acquire its identity before it is combined with other rows.

The preparation of player-level tables follows a similar approach (extracting player-related rows), given that they cannot be reconstructed from `tbox_lba` (indeed the latter does not include player-level details). Additionally, once the `for` loop executes, player names are cleaned up so as to remove leading jersey number prefixes and trailing foul markers. Plus, aggregation is done by `Team` and `Player` (instead of `Round` and `Game`); specifically, the `Team` column is also included in the aggregation clause so as to discriminate between a given player’s performances for different clubs.

> Since box scores frequently include players with zero minutes played, a clear, correct definition of games played (`GP`) is critical. Using `GP = n()` would count these players' presence in a box score even though they did not enter the game. Additionally, minutes are rounded to whole numbers in LBA box scores; for instance, players who appeared in a game very briefly (e.g., less than one whole minute) are nonetheless assigned a value of 1 in the `MIN` column, while `MIN == 0` is only used for player who did not enter a game. In light of these considerations, using `GP = sum(MIN > 0)` reliably discriminates between players who did enter the game and those who didn't (in one or more games). Plus, given that R treats `TRUE` as 1 and `FALSE` as 0 when summing logical values, this directly counts the games with positive recorded minute values.

## Data dictionaries

The six tables below define every column in the corresponding CSV, in file order.

### `tbox_lba.csv`: Team Totals

One row per team (16 rows). The counting statistics are totals across Rounds 1–9.

| Column | Description |
|---|---|
| `Team` | Standardised name of the team in this row |
| `GP` | Number of games played by the team |
| `MIN` | Elapsed team minutes across all fixtures, computed by dividing each team-game minutes total by five, rounding, then summing |
| `PTS` | Points scored |
| `W` | Number of wins by the team |
| `L` | Number of losses by the team |
| `P2M` | Two-point field goals made |
| `P2A` | Two-point field goals attempted |
| `P2p` | Two-point field-goal percentage, computed as (`P2M` / `P2A`) × 100 |
| `P3M` | Three-point field goals made |
| `P3A` | 3-point field goals attempted |
| `P3p` | Three-point field-goal percentage, computed as (`P3M` / `P3A`) × 100 |
| `FTM` | Free throws made |
| `FTA` | Free throws attempted |
| `FTp` | Free-throw percentage, computed as (`FTM` / `FTA`) × 100 |
| `OREB` | Offensive rebounds |
| `DREB` | Defensive rebounds |
| `AST` | Assists |
| `TOV` | Turnovers recorded |
| `STL` | Steals credited |
| `BLK` | Blocks credited |
| `PF` | Personal fouls committed |
| `PM` | Sum of the team’s game margins |

### `obox_lba.csv`: Opponents’ Totals Against Each Team

One row per focal team (16 rows). Counts and shooting percentages describe its opponents only in their games against it. The team key and ordering match `tbox_lba.csv`, while `PM` still uses the focal team’s sign.

| Column | Description |
|---|---|
| `Team` | Focal team whose opponents are being summarised (not an individual opponent’s name) |
| `GP` | Number of games played against the focal team |
| `MIN` | Elapsed team minutes across all fixtures, computed by dividing each opponent’s team-game minutes total by five, rounding, then summing |
| `PTS` | Points scored by opponents against the focal team (i.e., points conceded by the focal team) |
| `W` | Opponent wins against the focal team (i.e., focal team losses) |
| `L` | Opponent losses against the focal team (i.e., focal team wins) |
| `P2M` | Two-point field goals made by opponents against the focal team |
| `P2A` | Two-point field goals attempted by opponents against the focal team |
| `P2p` | Two-point field-goal percentage, computed as (`P2M` / `P2A`) × 100 |
| `P3M` | Three-point field goals made by opponents against the focal team |
| `P3A` | Three-point field goals attempted by opponents against the focal team |
| `P3p` | Three-point field-goal percentage, computed as (`P3M` / `P3A`) × 100 |
| `FTM` | Free throws made by opponents against the focal team |
| `FTA` | Free throws attempted by opponents against the focal team |
| `FTp` | Free-throw percentage, computed as (`FTM` / `FTA`) × 100 |
| `OREB` | Offensive rebounds credited to opponents against the focal team |
| `DREB` | Defensive rebounds credited to opponents against the focal team |
| `AST` | Assists credited to opponents against the focal team |
| `TOV` | Turnovers recorded by opponents against the focal team |
| `STL` | Steals credited to opponents against the focal team |
| `BLK` | Blocks credited to opponents against the focal team |
| `PF` | Personal fouls committed by opponents against the focal team. |
| `PM` | Cumulative points scored minus points conceded from the focal team’s perspective, matching the sign in `tbox_lba.csv` |

### `pbox_lba.csv`: Player Totals by Club

One row per `Team`–`Player` combination (244 rows). If a player appears for two clubs, their contributions are kept separate. `GP` counts games with positive recorded minutes. Zero-attempt shooting percentages are set to zero.

| Column | Description |
|---|---|
| `Team` | Standardised name of the team in this row |
| `Player` | Cleaned player name, with jersey-number prefixes and trailing foul markers removed |
| `GP` | Games played for the listed team, counted as player rows where `MIN > 0` |
| `MIN` | Sum of the player’s recorded minutes for the listed team |
| `PTS` | Points scored |
| `P2M` | Two-point field goals made |
| `P2A` | Two-point field goals attempted |
| `P2p` | Two-point field-goal percentage, computed as (`P2M` / `P2A`) × 100 |
| `P3M` | Three-point field goals made |
| `P3A` | 3-point field goals attempted |
| `P3p` | Three-point field-goal percentage, computed as (`P3M` / `P3A`) × 100 |
| `FTM` | Free throws made |
| `FTA` | Free throws attempted |
| `FTp` | Free-throw percentage, computed as (`FTM` / `FTA`) × 100 |
| `OREB` | Offensive rebounds |
| `DREB` | Defensive rebounds |
| `AST` | Assists |
| `TOV` | Turnovers recorded |
| `STL` | Steals credited |
| `BLK` | Blocks credited |
| `PF` | Personal fouls committed |
| `PM` | Sum of the player’s game-level plus-minus values for the listed team |

### `tbox_lba_full.csv`: Team-Game Box Scores

One row per team per fixture (144 rows). Each fixture contributes two `TOTALI` rows, and `Round` plus `Game` identifies the fixture.

| Column | Description | Original LBA label |
|---|---|---|
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV) | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`) | (derived) |
| `Team` | Standardised name of the team in this row | (derived) |
| `PTS` | Points scored. | `Pun` |
| `OppPTS` | Points scored by the opposing team in the fixture | (derived) |
| `Margin` | Focal team’s points scored minus points allowed, computed as `PTS − OppPTS` | (derived) |
| `Outcome` | Focal team’s result (`W` for win or `L` for loss) | (derived) |
| `MIN` | Total player minutes recorded for the focal team in the fixture, before dividing by five | `Min` |
| `SF` | Starting-five field retained from the totals row | `SF` |
| `PF` | Personal fouls recorded for the focal team | `Falli - C` |
| `PFD` | Fouls drawn by the focal team | `Falli - S` |
| `FG2M` | Two-point field goals made | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score | `Tiri da 2 - %` |
| `SC` | Dunks made | `SC` |
| `P3M` | Three-point field goals made | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score | `Tiri da 3 - %` |
| `FTM` | Free throws made | `Tiri Liberi - R` |
| `FTA` | Free throws attempted | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score | `Tiri Liberi - %` |
| `OREB` | Offensive rebounds | `Rimbalzi - O` |
| `DREB` | Defensive rebounds | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score | `Rimbalzi - T` |
| `BLK` | Blocks credited | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender | `Stoppate - S` |
| `TOV` | Turnovers recorded | `Palle - P` |
| `STL` | Steals credited | `Palle - R` |
| `AST` | Assists | `ASS` |
| `League Rating` | LBA box-score evaluation value for the team’s totals row | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source (not the possession-based `ORtg` computed in the analysis) | `Valutazione - OER` |
| `+/-` | Source plus-minus field; for a player, it is the score differential while on the court; on team totals, it is retained as exported, not used for game margin | `Valutazione - +/-` |

### `obox_lba_full.csv`: Paired Team-Game Box Scores

One row per focal team per fixture (144 rows). Unprefixed stats describe the team in `Team`; `Opp` columns describe its opponent from the other row in the same fixture.

| Column | Description | Original LBA label |
|---|---|---|
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV) | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`) | (derived) |
| `Team` | Standardised name of the team in this row | (derived) |
| `PTS` | Points scored | `Pun` |
| `OppPTS` | Points scored by the opposing team in the fixture | (derived) |
| `Margin` | Focal team’s points scored minus points allowed, computed as `PTS − OppPTS` | (derived) |
| `OppMargin` | Opponent’s scoring margin, the negative of `Margin` | (derived) |
| `Outcome` | Focal team’s result (`W` for win or `L` for loss) | (derived) |
| `MIN` | Total player minutes recorded for the focal team in the fixture, before dividing by five | `Min` |
| `OppMIN` | Sum of the opposing team’s player minutes in the fixture | (derived) |
| `SF` | Starting-five field retained from the totals row | `SF` |
| `PF` | Personal fouls recorded for the focal team | `Falli - C` |
| `PFD` | Fouls drawn by the focal team | `Falli - S` |
| `OppPF` | Personal fouls committed by the opposing team | (derived) |
| `FG2M` | Two-point field goals made | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score | `Tiri da 2 - %` |
| `OppP2M` | Two-point field goals made by the opposing team | (derived) |
| `OppP2A` | Two-point field goals attempted by the opposing team | (derived) |
| `OppP2p` | Opposing team’s two-point field-goal percentage, computed as (`OppP2M` / `OppP2A`) × 100 | (derived) |
| `SC` | Dunks made | `SC` |
| `P3M` | Three-point field goals made | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score | `Tiri da 3 - %` |
| `OppP3M` | Three-point field goals made by the opposing team | (derived) |
| `OppP3A` | Three-point field goals attempted by the opposing team | (derived) |
| `OppP3p` | Opposing team’s three-point field-goal percentage, computed as (`OppP3M` / `OppP3A`) × 100 | (derived) |
| `FTM` | Free throws made | `Tiri Liberi - R` |
| `FTA` | Free throws attempted | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score | `Tiri Liberi - %` |
| `OppFTM` | Free throws made by the opposing team | (derived) |
| `OppFTA` | Free throws attempted by the opposing team | (derived) |
| `OppFTp` | Opposing team’s free-throw percentage, computed as (`OppFTM` / `OppFTA`) × 100 | (derived) |
| `OREB` | Offensive rebounds | `Rimbalzi - O` |
| `DREB` | Defensive rebounds | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score | `Rimbalzi - T` |
| `OppOREB` | Offensive rebounds credited to the opposing team | (derived) |
| `OppDREB` | Defensive rebounds credited to the opposing team | (derived) |
| `BLK` | Blocks credited | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender | `Stoppate - S` |
| `OppBLK` | Blocks credited to the opposing team | (derived) |
| `TOV` | Turnovers recorded | `Palle - P` |
| `STL` | Steals credited | `Palle - R` |
| `OppTOV` | Turnovers recorded for the opposing team | (derived) |
| `OppSTL` | Steals credited to the opposing team | (derived) |
| `AST` | Assists | `ASS` |
| `OppAST` | Assists credited to the opposing team | (derived) |
| `League Rating` | LBA box-score evaluation value for the team’s totals row | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source (not the possession-based `ORtg` computed in the analysis) | `Valutazione - OER` |
| `+/-` | Source plus-minus field; for a player, it is the score differential while on the court; on team totals, it is retained as exported, not used for game margin | `Valutazione - +/-` |

### `pbox_lba_full.csv`: Player-Game Box Scores

One row per listed player per team per fixture (1,697 rows). Zero-minute player entries are retained, but the `Squadra` and `TOTALI` rows are excluded.

| Column | Description | Original LBA label |
|---|---|---|
| `Player` | Cleaned player name, with jersey-number prefixes and trailing foul markers removed | `Giocatore` |
| `Team` | Standardised name of the team in this row | (derived) |
| `Round` | Two-digit regular-season round identifier (`01`–`09` in the CSV) | (derived) |
| `Game` | Scheduled fixture identifier within the round, shared by its two teams | (derived) |
| `Date` | Game date in `YYYY-MM-DD` format | (derived) |
| `Side` | Home or away side for the team in this row (`Home` or `Away`) | (derived) |
| `PTS` | Points scored | `Pun` |
| `MIN` | Player’s recorded minutes in the fixture, in whole minutes | `Min` |
| `SF` | Starting-five flag (`✓` denotes a manually marked starter, blank is unmarked | `SF` |
| `PF` | Personal fouls committed | `Falli - C` |
| `PFD` | Personal fouls drawn | `Falli - S` |
| `FG2M` | Two-point field goals made | `Tiri da 2 - R` |
| `FG2A` | Two-point field goals attempted | `Tiri da 2 - T` |
| `FG2%` | Two-point field-goal percentage as reported in the source box score | `Tiri da 2 - %` |
| `SC` | Dunks made | `SC` |
| `P3M` | Three-point field goals made | `Tiri da 3 - R` |
| `P3A` | 3-point field goals attempted | `Tiri da 3 - T` |
| `P3%` | Three-point field-goal percentage as reported in the source box score | `Tiri da 3 - %` |
| `FTM` | Free throws made | `Tiri Liberi - R` |
| `FTA` | Free throws attempted | `Tiri Liberi - T` |
| `FT%` | Free-throw percentage as reported in the source box score | `Tiri Liberi - %` |
| `OREB` | Offensive rebounds | `Rimbalzi - O` |
| `DREB` | Defensive rebounds | `Rimbalzi - D` |
| `REB` | Total rebounds as reported in the source box score | `Rimbalzi - T` |
| `BLK` | Blocks credited | `Stoppate - D` |
| `BLKA` | Shot attempts blocked by a defender | `Stoppate - S` |
| `TOV` | Turnovers recorded | `Palle - P` |
| `STL` | Steals credited | `Palle - R` |
| `AST` | Assists | `ASS` |
| `League Rating` | LBA box-score evaluation value, as reported in the source | `Valutazione - Lega` |
| `OER` | Offensive Efficiency Rating as reported in the source (not the possession-based `ORtg` computed in the analysis) | `Valutazione - OER` |
| `+/-` | Source plus-minus field; for a player, it is the score differential while on the court; on team totals, it is retained as exported, not used for game margin | `Valutazione - +/-` |
