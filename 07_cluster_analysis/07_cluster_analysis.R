# This script leverages selected BasketballAnalyzeR functions to cluster teams
# and selected players competing in the 2026/2027 Lega Basket Serie A (LBA)
# regular season.
# Specifically, the kclustering() and hclustering() functions are used to
# cluster teams and players, respectively.
# Additionally, BasketballAnalyzeR::bubbleplot() is used to visualize results
# of the k-means clustering procedure.


# Setup ########################################################################

# (Install and) load the required packages
#install.packages("dendextend")
#install.packages("ggplotify")
library(BasketballAnalyzeR)
library(dplyr)
library(dendextend)
library(ggplotify)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba.csv")
pbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba_full.csv",
                          check.names = FALSE)
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv")

# Initialize an empty list to store plots to be saved
list_plot <- list()

# Output: plots (replace these paths with real ones)
path_plot <- c(
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/01_kmeans_variance.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/03_kmeans_bp.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/04_hclust_variance.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/06_hclust_dg.png")
# N.B. Radial plots are to be saved manually


# 1. K-MEANS CLUSTERING OF LBA TEAMS ###########################################

# Compute Possessions, Pace, Offensive and Defensive Ratings, and Four Factors
# for all LBA teams
lba_FF <- fourfactors(tbox_lba, obox_lba)

# Define ratios of selected statistics
r_efgp <- lba_FF$F1.Off / lba_FF$F1.Def
r_to <- lba_FF$F2.Def / lba_FF$F2.Off
r_ft <- lba_FF$F4.Off / lba_FF$F4.Def

# Define the matrix to be used for k-means clustering
kclust_data <- data.frame(r_efgp, r_to, lba_FF$F3.Off, lba_FF$F3.Def, r_ft)

# Rename columns for clarity
colnames(kclust_data) <- c("eFG%_Ratio", "TO_Ratio", "REBp_Off", "REBp_Def",
                           "FTR_Ratio")

# BasketballAnalyzeR::kclustering() (which returns an object of class
# 'kclustering') has to be used in two consecutive steps.
# Firstly, it has to be used without specifying a value for the 'k' argument
# (setting the number of clusters) in order to generate the plot of the ratio
# BD/TD and consequently decide the number of clusters.
# Secondly, it has to be used specifying the number of clusters to be defined.

# Use set.seed(123) for reproducibility.
# This is needed due to the iterative nature of the k-means clustering algorithm,
# with results changing from one running to another.
set.seed(123)

kclust_1 <- kclustering(kclust_data)

# Generate the plot of the ratio BD/TD (this requires the 'dendextend' package)
list_plot[[1]] <- plot(kclust_1) +
  labs(
    title =
      "Variance Vs. Number Of Clusters For K-Means Clustering Of LBA Teams")
# In light of the low number of cases (16 teams), the optimal number of clusters
# seems to be 5, with a total clusterization quality of BD/TD ≈ 67.7%.

set.seed(123)

kclust_2 <- kclustering(kclust_data, k = 5, labels = tbox_lba$Team)
# The kclust_2 object is a list of data frames containing the subjects' cluster
# identifiers, the clusters' composition, and the clusters' profiles (i.e., the
# average of the variables within the clusters).

# Plot the average profile of each cluster by means of radial plots
plot(kclust_2)

# Let's now create a bubble plot displaying the Net Rating (x-axis) and
# Offensive Pace (y-axis) of LBA teams, the number of wins (bubble size), and
# the cluster to which the team has been assigned (bubble color).

# Store the cluster each team belongs to in an object of class 'factor'
cluster <- as.factor(kclust_2$Subjects$Cluster)

bp_data <- data.frame(
  Team = tbox_lba$Team,
  NRtg = lba_FF$ORtg - lba_FF$DRtg,
  PACE.Off = lba_FF$PACE.Off,
  Cluster = cluster,
  W = tbox_lba$W)

list_plot[[2]] <- bubbleplot(
  bp_data, id = "Team", x = "NRtg", y = "PACE.Off", col = "Cluster", size = "W",
  text.size = 4, labels = c("Net Rating", "Offensive Pace", "Cluster", "Wins"),
  title = "K-Means Clustering Of LBA Teams") +
  theme_light()

# Optional cleanup
rm(bp_data, kclust_1, kclust_2, kclust_data, lba_FF, cluster, r_efgp, r_to, r_ft)


# 2. AGGLOMERATIVE HIERARCHICAL CLUSTERING OF LBA PLAYERS ######################

# Compute total personal fouls drawn by each players
pbox_lba_fd <- pbox_lba_full %>%
  group_by(Team, Player) %>%
  summarise(GP = sum(MIN > 0), MIN = sum(MIN), FD = sum(PFD)) %>%
  arrange(Team, desc(GP), desc(MIN))

# Double-check for perfect identity in the content of columns shared both by
# pbox_lba_fd and pbox_lba (if so, all calls below return TRUE)
identical(pbox_lba_fd$Team, pbox_lba$Team)
identical(pbox_lba_fd$Player, pbox_lba$Player)
identical(pbox_lba_fd$GP, pbox_lba$GP)
identical(pbox_lba_fd$MIN, pbox_lba$MIN)

# Attach personal fouls drawn by each player to pbox_lba, and filter for players
# who played at least 150 minutes over the 2026/2027 LBA regular season so far
hclust_pbox_lba <- pbox_lba %>%
  mutate(FD = pbox_lba_fd$FD, .after = PF) %>%
  subset(MIN >= 150)

# Select variables to be analyzed
attach(hclust_pbox_lba)

hclust_data <- data.frame(
  P2M, P3M, FTM, OREB, DREB, AST, TOV, STL, BLK, FD
  ) / MIN * 40

detach(hclust_pbox_lba)

# BasketballAnalyzeR::hclustering() has to be used in two consecutive steps,
# similar to BasketballAnalyzeR::kclustering().

hclust_1 <- hclustering(hclust_data)

# Generate the plot of the ratio BD/TD (this requires the 'dendextend' package)
list_plot[[3]] <- plot(hclust_1) +
  labs(
    title =
      "Variance Vs. Number Of Clusters For Agglomerative Hierarchical Clustering Of LBA Players")

hclust_2 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k = 9)

# Plot the average profile of each cluster by means of radial plots
plot(hclust_2, profiles = TRUE)

# Construct the dendrogram displaying the hierarchy of clusters, along with
# the players featured in each of them
list_plot[[4]] <- plot(
  hclust_2, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5,
  title = "Agglomerative Hierarchical Clustering Of LBA Players")

# Save plots as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[i], plot = list_plot[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300, bg = "white")
  rm(i)
}

# Optional cleanup
rm(hclust_1, hclust_2, hclust_data, hclust_pbox_lba, list_plot, pbox_lba_fd,
   path_plot)
