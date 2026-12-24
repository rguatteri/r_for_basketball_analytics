# This script leverages selected BasketballAnalyzeR functions to cluster teams
# and selected players competing in the 2026/2027 Lega Basket Serie A (LBA)
# regular season.
# Specifically, the kclustering() and hclustering() functions are used to
# cluster teams and players, respectively.
# Additionally, BasketballAnalyzeR::bubbleplot() is used to visualize results
# of the k-means clustering procedure.


# Introduction: Cluster Analysis ###############################################

# Cluster analysis is the unsupervised classification of individual cases into
# groups (whose profile design spontaneously emerges from data) so that cases in
# a cluster are very similar (according to one or more given criteria) to each
# other and very different from those in other clusters.
# Within-cluster homogeneity and between-cluster separation are measured by
# referring to a distance metric or a dissimilarity metric.
# Specifically, for numerical variables, distance metrics are appropriate, while
# for categorical variables, dissimilarity metrics should be preferred.

# ("unsupervised" means it aims to recognize the natural groups that appear in
# the data structure)

# A high-level cluster analysis workflow encompasses the following steps.
# First, one must select the best set of variables to be included in the
# analysis, meaning that the elimination of one of them or the addition of a new
# variable does not substantially modify the identified structure of groups.
# Next, variables must be standardized (i.e., manipulated so as to have mean = 0
# and SD = 1).
# Subsequently, one must select the clustering method, which can be either
# agglomerative or divise, hierarchical or non-hierarchical.
# In agglomerative clustering methods, the starting point is given by as many
# clusters as cases, the most similar of which are clustered together, until
# all groups are merged into a single cluster.
# In divisive clustering methods, all cases are initially grouped in a single
# cluster, which is gradually divided into subgroups, until resulting into
# singleton clusters of individual cases.
# In (agglomerative or divise) hierarchical methods, the members of
# inferior-ranking clusters become members of larger, higher-ranking clusters,
# hence there is a hierarchical attribution of units to clusters.
# In (agglomerative or divise) non-hierarchical methods, a single partition is
# produced, and the number of clusters must be set a priori.

# In both hierarchical and non-hierarchical methods, the obtained partition is
# evaluated as satisfactory when within-cluster homogeneity is rather high and
# clusters are well separated.
# This can be done by resorting to the decomposition of the Total Deviance (TD)
# in Between Deviance (BD) and Within Deviance (WD).
# TD is the numerator of the variance (which in turn is defined as "somma degli
# scarti al quadrato / N").


# Setup ########################################################################

# (Install and) load the required packages
#install.packages("dendextend")
library(BasketballAnalyzeR)
library(dplyr)
library(dendextend)

# Load the required data sets (replace these paths with real ones)
obox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/obox_lba.csv")
pbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba.csv")
pbox_lba_full <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/pbox_lba_full.csv",
                          check.names = FALSE)
tbox_lba <- read.csv("path/to/r_for_basketball_analytics/00_data/tables_data/tbox_lba.csv")

# Initialize an empty list to store plots to be saved
list_plot <- list()

# Output: radial plots (replace these paths with real ones)
path_plot <- c(
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/01_kmeans_variance.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/03_kmeans_bp.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/04_hclust_variance.png",
  "path/to/r_for_basketball_analytics/07_cluster_analysis/plots_cluster_analysis/06_hclust_dg.png")
# N.B. Radial plots are to be saved manually


# 1. K-MEANS CLUSTERING OF LBA TEAMS ###########################################

# K-means clustering is a divisive non-hierarchical clustering method
# encompassing the following steps.
# 1. Randomly choose k initial cluster centers (also called initial seeds);
# 2. Assign each subject to its nearest cluster;
# 3. Compute each cluster's centroid (i.e., the geometric center of a cluster)
# by averaging the coordinates of the subjects in the group;
# 4. Re-compute the subject-centroid distances, and re-assign each subject to
# its nearest cluster;
# 5. Continue until convergence (i.e., when the centroids remain relatively
# stable); to this purpose, k-means clustering usually employs the Euclidean
# distance, which guarantess the algorithm's convergence.
# The algorithm is usually ran a certain number of times, and the best solution
# is then chosen according to a given criterion.

# In this analysis, teams are clustered based on Effective Field Goal Percentage
# (eFG%), turnovers per possession (TO Ratio), rebounding percentage (REB%), and
# Free Throw Rate (FT Rate).
# Specifically, for eFG% and FT Rate, the ratio of the offensive over defensive
# statistic is defined; vice versa for TO Ratio.

# The fourth Factor (i.e., free throw rate [FT Rate]) was not used initially,
# given that the first three Factors are usually regarded as the most influential.
# However, as of Round 12 (with k = 5):
# When including it, the clusters' composition was:
# Trento, Verona (CHI = 0.35); BC Roma, Napoli, Reggio Emilia, Udine (CHI = 0.34);
# Maxima Roma, Treviso, Trieste (CHI = 0.27); Bologna, Milano, Varese (CHI = 0.22);
# Cantù, Scafati, Tortona, Venezia (CHI = 0.33).
# This result somehow reflects the LBA ranking (apart from the presence of
# Napoli and Venezia in the respective clusters).

# When excluding it, the clusters' composition was:
# Bologna, Milano, Napoli, Varese (CHI = 0.26); Verona (CHI = 0); Cantù, Scafati,
# Tortona, Udine, Venezia (CHI = 0.4); BC Roma, Maxima Roma, Trento (CHI = 0.14);
# Reggio Emilia, Treviso, Trieste (CHI = 0.25).
# This result was also somehow aligned with the LBA ranking, nonetheless I'm not
# 100% happy with the presence of a single-team cluster.


# Please note the analysis presented in the book clustered teams based on
# Offensive Rating (ORtg), Defensive Rating (DRtg), Effective Field Goal
# Percentage (eFG%), turnovers per possession (TO Ratio), rebounding percentage
# (REB%), 3-pointers made, and steals.
# Specifically, for ORtg and DRtg, eFG%, TO Ratio, and steals, ratios of the
# offensive over defensive statistics were defined, having the meaning of how
# well teams performed with respect to the opponents (better performances
# correspond to higher ratios), which is investigated by the analysis conducted
# here as well.

# However, some of these variables (ratios) convey substantially overlapping
# information, meaning that certain dimensions of team performance receive
# greater implicit weight in the clustering procedure.
# Examples include Rtg Ratio and eFG% Ratio (whose correlation has been
# separately assessed as r = 0.91) and TO Ratio and STL Ratio (r = –0.73).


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

# The resulting plot displays the pattern of the explained variance (i.e., a
# measure of the clusterization quality) with respect to the number of clusters.
# Specifically, the solid line represents the ratio of the Between Deviance (BD)
# over the Total Deviance (TD), which improves as the number of clusters
# increases.
# Generally speaking, when BD/TD > 50%, clusterization explains more than half
# of the total variability.
# The dotted line represents the percentage increase of the BD/TD ratio when
# moving from a (k – 1)-cluster to a k-cluster solution.
# Ideally, the clusterization procedure should achieve the highest quality with
# as few clusters as possible.

# Using this plot, one should identify a threshold below which the improvement
# obtained thanks to an additional cluster is too low to justify the higher
# complexity generated by the additional cluster itself.
# In general, this threshold is identified on an elbow of the dotted line.

# In light of the low number of cases (16 teams), the optimal number of clusters
# seems to be 5, with a total clusterization quality of BD/TD ≈ 67.7%.
# By excluding FT-Rate-related information, BD/TD ≈ 71.6% with k = 5.

set.seed(123)

kclust_2 <- kclustering(kclust_data, k = 5, labels = tbox_lba$Team)

# The kclust_2 object is a list of data frames containing the subjects' cluster
# identifiers, the clusters' composition, and the clusters' profiles (i.e., the
# average of the variables within the clusters).
# Additionally, for each cluster, the Cluster Heterogeneity Index (CHI) is
# computed, which is an average measure of the variability within the cluster
# (the lower, the better).
# Values of CHI < 50% can generally be regarded as satisfactory, however, when
# the number of cases to be classified is high, this threshold has to be raised,
# and it is common to obtain some highly heterogeneous clusters among others.

plot(kclust_2)

# This second plot() call generates a radial plot of the average profile of each
# cluster, together with the respective CHI index.

# The obtained clusters are highly homogeneous, having CHI values ranging from
# 0.22 to 0.35 (well below the 0.5 threshold).

# (The information in the paragraph below refer to data BEFORE Round 12)
# Additionally, moving from Cluster 1 to 5, one generally tends to move from
# top- to bottom-ranked teams (as of Round 11 of the 2026/2027 LBA regular
# season), although there are some notable exceptions (such as Udine in Cluster
# 2, Trento in Cluster 3, Maxima Roma in Cluster 4, and especially Venezia in
# Cluster 5).

# (The information in the paragraph below refer to data BEFORE Round 12)
# Cluster 1 features the first four ranked teams as of Round 11 (Bologna,
# Napoli, Milano, and Varese), which exhibit good offensive skills in terms of
# eFG% Ratio and REB% Off.
# Interestingly, Cluster 3 (featuring Trento and Treviso) shows a profile whose
# shape is similar to that of Cluster 1, although recording much lower values in
# the analyzed variables.
# In contrast, teams featured in Cluster 2 (Udine and Verona) show much higher
# REB% Off and REB% Def values.
# Cluster 4 and 5 (generally featuring bottom-ranked teams) show values lower
# than the average in all analyzed variables (apart from TO Ratio and REB% Def,
# respectively).
# Specifically, the above-average REB% Def observed in Cluster 5 might be due to
# the presence of Venezia in this cluster.
# This team might also be responsible of the higher heterogeneity of this
# cluster compared to others.

# Let's now create a bubble plot displaying the Net Rating (x-axis) and
# Offensive Pace (y-axis) of LBA teams, the number of wins (bubble size), and
# the cluster to which the team has been assigned (bubble color).
# Please note that in the analysis presented in the book, the x- and y-axis of
# the bubble plot displayed total points scored and allowed by LBA teams,
# respectively.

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

# N.B. To improve readability, the bubble size is re-scaled between 0 and 100
# (corresponding to the minimum and maximum number of wins, respectively).
# To prevent this, one can set the 'scale.size' argument to FALSE (which is set
# to TRUE by default).

# As expected, moving from left to right (i.e., from lower to higher Net Rating
# values), one generally tends to move towards teams who recorded increasingly
# more wins.
# On the other side, when moving from bottom to top (i.e., from slower- to
# faster-paced teams), one does not necessarily move towards teams winning the
# most games.
# This seems to suggest that playing at a faster pace does not necessarily leads
# to more wins.

# Teams belonging to Cluster 5 tend to fall into the bottom-left quadrant, while
# those featured in Cluster 4 are located in the right-most portion of the chart.
# Interestingly, Milano won the third-most games so far in the season (8, tied
# with Maxima Roma and Treviso) despite playing at a pretty slow Pace (the
# latter comparable to that of bottom-ranked teams).
# Teams belonging to Cluster 1, 2, and 3 tend to fall somewhere in between and
# mostly in the central-upper portion of the chart.
# These teams play at a generally fast Pace, yet their Net Rating values are
# close to zero.

# Optional cleanup
rm(bp_data, kclust_1, kclust_2, kclust_data, lba_FF, cluster, r_efgp, r_to, r_ft)


# 2. AGGLOMERATIVE HIERARCHICAL CLUSTERING OF LBA PLAYERS ######################

# Agglomerative hierarchical clustering aims at building a hierarchy of clusters.
# The starting points are provided by N singleton clusters (each containing only
# one case) and a symmetric matrix of distances (D^p) or dissimilarities (∆).
# Upon searching the matrix for the nearest pair of clusters (I and J), these
# two are merged into a single cluster (IJ).
# Next, the values in the matrix are updated by deleting the rows and columns
# corresponding to clusters I and J, and adding new rows and columns that
# collect the distances between cluster (IJ) and the remaining clusters.
# These two steps are then repeated for N – 1 times, until all cases belong to a
# single cluster.

# Results from a hierarchical clustering procedure depends on the choice of the
# distance (dissimilarity) measure used in the procedure.
# The most commonly used methods compute the distance between two clusters as
# single linkage (nearest neighbor), complete linkage (furthest neighbor), or
# average linkage.
# Nearest and furthest neighbor take into account the shortest and longest
# distance, respectively, between any two members in the two clusters, while
# average linkage takes into account the average distance between all pairs of
# the two clusters' members.
# Other widespread methods (using the original data matrix) are the cluster
# method and the Ward minimum deviance method.
# In BasketballAnalyzeR::hclustering(), the agglomeration method to be used is
# set via the 'linkage' argument, which takes all the linkage methods supported
# by the general hclust() function.
# Specifically, it can take the following characters: "ward.D", "ward.D2",
# "single", "complete", "average" (= UPGMA), "mcquitty" (= WPGMA),
# "median" (= WPGMC) or "centroid" (= UPGMC).
# By default, BasketballAnalyzeR::hclustering() uses "ward.D".

# In this analysis, players who played at least 150 minutes over the 2026/2027
# LBA regular season are clustered based on selected per-40-minute statistics.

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

# N.B. Since BasketballAnalyzeR::hclustering() standardizes every column of
# hclust_data, multiplying per-minute statistics by 40 produces the same
# standardized data (apart from negligible floating-point differences).
# In other words, per-minute statistics yield the same clustering solution of
# per-40-minute statistics (the latter being usually used).

# BasketballAnalyzeR::hclustering() has to be used in two consecutive steps,
# similar to BasketballAnalyzeR::kclustering().

hclust_1 <- hclustering(hclust_data)

# Generate the plot of the ratio BD/TD (this requires the 'dendextend' package)
list_plot[[3]] <- plot(hclust_1) +
  labs(
    title =
      "Variance Vs. Number Of Clusters For Agglomerative Hierarchical Clustering Of LBA Players")


# 2.1 Trying Multiple K Values #################################################

# In light of the high number of players taken into account and the percentage
# increase of 8% in clusterization when moving from a 5-cluster to a
# 6-cluster solution, the latter is picked to carry out the analysis, with an
# overall clusterization quality of ≈ 51%.

hclust_2 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k = 6)

plot(hclust_2, profiles = TRUE)
# The obtained clusters are quite heterogeneous, with Cluster 5 and 6 having
# CHI values of 0.8 and 0.53, respectively.
# Additionally, Cluster 1 and 3 have CHI values of 0.48 and 0.36, respectively.

plot(hclust_2, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5, title =
       "Agglomerative Hierarchical Clustering Of LBA Players Based On Per-Minute Statistics (K = 6)")


# Let's try using k = 7 (corresponding to an overall clusterization quality of
# ≈ 53.6%)
hclust_2_k7 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k = 7)

plot(hclust_2_k7, profiles = TRUE)
# Cluster 6 and 7 still have CHI values of 0.8 and 0.53, respectively.
# Additionally, Cluster 1 and 3 still have CHI values of 0.48 and 0.36,
# respectively.

plot(hclust_2_k7, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5,
     title = "Agglomerative Hierarchical Clustering Of LBA Players (K = 7)")


# Let's try using k = 8 (corresponding to an overall clusterization quality of
# ≈ 55.9%)
hclust_2_k8 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k = 8)

plot(hclust_2_k8, profiles = TRUE)
# Cluster 1 and 3 still have CHI values of 0.48 and 0.36, respectively.
# Additionally, there is a cluster (Cluster 7) still having CHI = 0.53, and
# another one (Cluster 6) with CHI = 0.65.

plot(hclust_2_k8, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5,
     title = "Agglomerative Hierarchical Clustering Of LBA Players (K = 8)")


# Let's try using k = 9 (corresponding to an overall clusterization quality of
# ≈ 58%)
hclust_2_k9 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k = 9)

plot(hclust_2_k9, profiles = TRUE)
# Here Cluster 6 still has CHI = 0.65, however, other clusters' CHI values range
# from 0.33 to 0.48 (which seems to be fine).

list_plot[[4]] <- plot(
  hclust_2_k9, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5,
  title = "Agglomerative Hierarchical Clustering Of LBA Players")


# Let's try using k = 10 (corresponding to an overall clusterization quality of
# ≈ 59.7%)
hclust_2_k10 <- hclustering(hclust_data, labels = hclust_pbox_lba$Player, k=10)

plot(hclust_2_k10, profiles = TRUE)

plot(hclust_2_k10, rect = TRUE, colored.branches = TRUE, cex.labels = 0.5,
     title =
       "Agglomerative Hierarchical Clustering Of LBA Players Based On Per-Minute Statistics (K = 10)")

# Apparently, using k = 10 doesn't substantially improve things.
# In light of this, I think using k = 9 represents the best compromise.

# The above-average heterogeneity of Cluster 6 is likely due to the presence of
# players playing multiple, different roles in the same cluster (Lajae Jones is
# listed as scoring guard; RJ Melendez is listed as power forward; Kelly Olynyk,
# Guglielmo Caruso, and John Brown are listed as centers).

# Similarities among players can be evaluated based on the height at which
# branches merge.
# For instance, players in Cluster 6 are merged with long branches, which is
# consistent with the high values of the CHI index for these clusters.
# In contrast, players in Cluster 7 (having CHI = 0.24, the lowest among all
# clusters) are merged with short branches.

# Save plots as PNGs
for (i in 1:length(list_plot)) {
  ggsave(filename = path_plot[i], plot = list_plot[[i]],
         width = 4800, height = 3500, units = "px", dpi = 300, bg = "white")
  rm(i)
}

# Optional cleanup
rm(hclust_1, hclust_2, hclust_data, hclust_pbox_lba, list_plot, pbox_lba_fd,
   path_plot)
rm(hclust_2_k10, hclust_2_k7, hclust_2_k8, hclust_2_k9)
