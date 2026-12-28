# Cluster Analysis of Teams and Players

This analysis uses `BasketballAnalyzeR::kclustering()` and `BasketballAnalyzeR::hclustering()` to group LBA teams and players, respectively, based on the similarity of their statistical profiles. Additionally, `BasketballAnalyzeR::bubbleplot()` is used to visualize the results of the k-means clustering procedure alongside Net Rating, Offensive Pace, and wins.

> Cluster analysis is the unsupervised classification of individual cases into groups, so that cases in a cluster are very similar to each other (i.e., the cluster is internally homogeneous) and very different from those in other clusters (i.e., clusters are well separated from each other). To evaluate the results, within-cluster homogeneity and between-cluster separation are measured by means of a distance metric (for numerical variables) or a dissimilarity metric (for categorical variables). To this purpose, the Total Deviance (TD, i.e., the sum of squared deviations from the mean, therefore being the numerator of the variance) is decomposed into Between Deviance (BD) and Within Deviance (WD): the higher the BD/TD ratio, the better the clusterization quality. Generally speaking, when BD/TD > 50%, clusterization explains more than half of the total variability.

> Clustering methods can be either agglomerative or divisive, and either hierarchical or non-hierarchical. Agglomerative methods start from as many clusters as cases and progressively merge the most similar ones, until having a single cluster; divisive methods start from a single cluster (grouping all cases) and progressively split it, until resulting into singleton clusters of individual cases. In hierarchical methods, the members of lower-ranking clusters become members of larger, higher-ranking clusters; in non-hierarchical methods, a single partition is produced, and the number of clusters (*k*) must be set a priori.

> Being cluster analysis an "unsupervised" procedure, it aims to recognize the natural groups that appear in the data structure, rather than assigning cases to predefined ones.

## Contents

| File/Directory | Purpose |
|---|---|
| [`07_cluster_analysis.R`](07_cluster_analysis.R) | R script containing the complete analysis |
| [`plots_cluster_analysis/`](plots_cluster_analysis/) | 6 result PNG figures |

## Dependencies and Input Data

The `07_cluster_analysis.R` script requires `BasketballAnalyzeR`, `dplyr`, `dendextend`, and `ggplotify`. See the [repository installation instructions](../README.md#installation) for a single command to install all dependencies.

The analysis requires [`obox_lba.csv`](../00_data/tables_data/obox_lba.csv), [`pbox_lba.csv`](../00_data/tables_data/pbox_lba.csv), [`pbox_lba_full.csv`](../00_data/tables_data/pbox_lba_full.csv), and [`tbox_lba.csv`](../00_data/tables_data/tbox_lba.csv). See the [data dictionaries](../00_data/README.md#data-dictionaries) for definitions.

## Analysis Workflow

- **Select Team-Level Variables:** compute the Four Factors and define five clustering variables: the offensive-over-defensive ratios of Effective Field Goal Percentage (eFG% Ratio) and Free Throw Rate (FT Rate Ratio), the defensive-over-offensive ratio of Turnovers per Possession (TO Ratio), and Offensive and Defensive Rebounding Percentages (REB% Off and REB% Def); for all three ratios, higher values correspond to better performances with respect to the opponents.
- **Cluster Teams:** perform k-means clustering, a partitional, non-hierarchical clustering method; briefly, this method randomly chooses *k* initial cluster centers, assigns each team to its nearest cluster, re-computes each cluster's centroid (i.e., the geometric center of a cluster) by averaging the coordinates of the subjects in the group, and re-assigns teams until convergence (i.e., when the centroids remain relatively stable).
- **Select Player-Level Variables:** compute ten per-40-minute statistics (2-pointers, 3-pointers, and free throws made, offensive and defensive rebounds, assists, turnovers, steals, blocks, and fouls drawn) for players with at least 150 minutes played.
- **Cluster Players:** perform agglomerative hierarchical clustering, which starts from as many (singleton) clusters as players and merges the nearest pair of clusters at each step, until all players belong to a single cluster; compare the solutions obtained with *k* values ranging from 6 to 10.
- **Choose the Number of Clusters:** both in k-means clustering and agglomerative hierarchical clustering, each clustering function is called twice: first without specifying `k` (to plot BD/TD against the number of clusters), then with the chosen value; variables are standardized (i.e., manipulated so as to have mean = 0 and standard deviation = 1) by both functions.

> **N.B.** The analysis presented in the [book](https://bodai.unibs.it/bdsports/bds1/) also clusters teams based on Offensive and Defensive Ratings (ORtg and DRtg), 3-pointers made, and steals (as well as eFG%, TO Ratio, and REB%). However, some of these variables convey substantially overlapping information, meaning that certain dimensions of team performance would receive greater implicit weight in the clustering procedure; examples include the Ratings ratio and eFG% Ratio (whose correlation has been separately assessed as *r* ≈ 0.92), and the steals ratio and TO Ratio (*r* ≈ 0.75). Additionally, the fourth Factor (FT Rate) was not used initially, given that the first three Factors are usually regarded as the most influential. However, excluding it leaves Verona in a single-team cluster (as of Round 12), although yielding a slightly higher clusterization quality (BD/TD ≈ 71.6% with *k* = 5). In light of this, FT Rate Ratio was ultimately included in the analysis.

> **N.B.** `BasketballAnalyzeR::hclustering()` supports all the linkage methods available in `hclust()`, set via the `linkage` argument: `"ward.D"` (the default, used here), `"ward.D2"`, `"single"` (nearest neighbor), `"complete"` (furthest neighbor), `"average"`, `"mcquitty"`, `"median"`, and `"centroid"`. The resulting clusters depend on the linkage method of choice. 

## How to Run the Analysis

Replace each `read.csv()` placeholder with the actual local path to the corresponding CSV before running the script. To regenerate exports, also update the output paths and make sure those directories exist. The results below can be read without running R.

> ⚠️ The script does not export the radial plots ([`02_kmeans_profiles.png`](plots_cluster_analysis/02_kmeans_profiles.png) and [`05_hclust_profiles.png`](plots_cluster_analysis/05_hclust_profiles.png)), which must be saved manually.

> ⚠️ Given that the k-means clustering algorithm chooses the initial cluster centers randomly, results can change from one run to another. Keep the `set.seed(123)` calls to reproduce the clusters (and their numbering) described below.

# Results

## K-Means Clustering of LBA Teams

### Number of Clusters

The picture below ([`01_kmeans_variance.png`](plots_cluster_analysis/01_kmeans_variance.png)) displays the pattern of the explained variance with respect to the number of clusters. The solid line represents the BD/TD ratio, which improves as the number of clusters increases; the dashed line represents the percentage increase of the BD/TD ratio when moving from a (*k* – 1)-cluster to a *k*-cluster solution.

![BD/TD ratio versus number of clusters for the k-means clustering of teams](plots_cluster_analysis/01_kmeans_variance.png)

Ideally, the clusterization procedure should achieve the highest quality with as few clusters as possible. Therefore, one should identify a threshold (generally an elbow of the dashed line) below which the improvement obtained thanks to an additional cluster is too low to justify the higher complexity it generates. In light of the low number of cases (16 teams), the optimal number of clusters seems to be 5, with BD/TD ≈ 67.7%.

### Cluster Profiles

The picture below ([`02_kmeans_profiles.png`](plots_cluster_analysis/02_kmeans_profiles.png)) displays the average profile of each cluster by means of radial plots, together with the respective Cluster Heterogeneity Index (CHI). The latter is an average measure of the variability within the cluster (the lower, the better). Values lower than 0.5 can generally be regarded as satisfactory, however, when the number of cases to be classified is high (as with players' clustering below), this threshold has to be raised, and it is common to obtain some highly heterogeneous clusters among others.

> **N.B.** In radial plots, the dashed blue line represents the league-wide average of each (standardized) variable, therefore points falling outside of it denote above-average values.

![Average profiles of the five team clusters](plots_cluster_analysis/02_kmeans_profiles.png)

The composition and the main characteristics of each cluster are summarized in the table below.

| Cluster | Teams | CHI | Profile |
| ---: | --- | ---: | --- |
| 1 | Trento, Verona | 0.35 | Highest REB% Off, but low TO Ratio; close to the average in all other variables |
| 2 | BC Roma, Napoli, Reggio Emilia, Udine | 0.34 | Lowest FT Rate Ratio; close to the average in all other variables |
| 3 | Maxima Roma, Treviso, Trieste | 0.27 | Highest FT Rate Ratio and above-average TO Ratio, but lowest REB% Def |
| 4 | Bologna, Milano, Varese | 0.22 | Highest eFG% Ratio and TO Ratio, along with above-average REB% Off |
| 5 | Cantù, Scafati, Tortona, Venezia | 0.33 | Highest REB% Def, but lowest eFG% Ratio, TO Ratio, and REB% Off |

The obtained clusters are quite homogeneous, having CHI values ranging from 0.22 to 0.35 (well below the 0.5 threshold). Additionally, they broadly reflect the LBA ranking as of Round 12. However, there are some prominent exceptions, namely including Napoli, Trieste, and Venezia: Napoli won nine games, yet it is clustered with a team that won six (Udine) and two teams that won three (BC Roma and Reggio Emilia); Trieste won four games, yet it is clustered with two teams that won eight (Maxima Roma and Treviso); Venezia won seven games, yet it is clustered with Tortona (winning five games), Scafati, and Cantù (the latter two being the bottom-ranked teams as of Round 12).

Most notably, Cluster 4 features three of the best-ranked LBA teams as of Round 12 (Bologna, Varese, and Milano, with 11, 9, and 8 wins, respectively), which shoot more efficiently than their opponents and force more turnovers than they commit. On the other hand, teams in Cluster 5 collect a high percentage of defensive rebounds, yet they perform worse than their opponents in terms of shooting efficiency, turnovers, and offensive rebounds.

As for Pallacanestro Reggiana (`Reggio Emilia`), it belongs to Cluster 2 (which interestingly features BC Roma and Udine, the teams Pallacanestro Reggiana will face on Round 14 and 15, respectively). Consistent with the profile of this cluster, it records the lowest FT Rate Ratio league-wide (≈ 0.61), meaning that its opponents get much more out of free throws than it does. Its eFG% Ratio (≈ 0.94) is the third-lowest league-wide, leading only Cantù and Scafati. 

### Net Rating, Pace, and Wins

The bubble plot below ([`03_kmeans_bp.png`](plots_cluster_analysis/03_kmeans_bp.png)) displays the Net Rating (x-axis) and Offensive Pace (y-axis) of LBA teams, the number of wins (bubble size), and the cluster to which each team has been assigned (bubble color).

> **N.B.** In the analysis presented in the book, the x- and y-axis respectively displayed total points scored and allowed instead.

![Net Rating versus Offensive Pace, with bubbles colored by cluster and sized by wins](plots_cluster_analysis/03_kmeans_bp.png)

> **N.B.** To improve readability, the bubble size is re-scaled between 0 and 100 (corresponding to the minimum and maximum number of wins, respectively), which is why the bubble of Cantù (one win) is barely visible. To prevent this, set `scale.size = FALSE` inside the `bubbleplot()` call.

As expected, when moving from left to right (i.e., from lower to higher Net Rating values), one generally tends to move towards teams that won more games. On the other hand, when moving from bottom to top (i.e., from slower- to faster-paced teams), one does not necessarily move towards teams winning the most games. This seems to suggest that playing at a faster Pace does not necessarily lead to more wins.

Teams belonging to Cluster 4 are located in the right-most portion of the chart, while those featured in Cluster 5 tend to fall into the bottom-left quadrant, with Scafati sitting just above the average Pace. Interestingly, Milano recorded the third-highest number of wins (8, tied with Maxima Roma and Treviso) despite playing at the second-slowest Pace league-wide.

Teams belonging to Clusters 1, 2, and 3 tend to fall somewhere in between, mostly in the central-upper portion of the chart: they generally play at a fast Pace, yet their Net Rating values are close to zero. The most notable exceptions are Udine, which plays at a slow Pace, and Pallacanestro Reggiana, whose Net Rating (≈ –8.1) is by far the lowest among these teams.

## Agglomerative Hierarchical Clustering of LBA Players

In this analysis, players with at least 150 minutes played over the 2026/2027 LBA regular season are clustered based on selected per-40-minute statistics. Given that variables are standardized, using per-minute instead of per-40-minute statistics yields the same clustering solution.

### Number of Clusters

The picture below displays the pattern of the explained variance with respect to the number of clusters for the 136 players included in the analysis ([`04_hclust_variance.png`](plots_cluster_analysis/04_hclust_variance.png)).

![BD/TD ratio versus number of clusters for the hierarchical clustering of players](plots_cluster_analysis/04_hclust_variance.png)

Moving from a 5-cluster to a 6-cluster solution increases the BD/TD ratio by ≈ 8%, bringing it above 50% (≈ 51%). Therefore, *k* = 6 was used as a starting point, and higher values were subsequently tested, as summarized in the table below.

| *k* | BD/TD (%) | CHI Range | Clusters With CHI > 0.5 |
| ---: | ---: | ---: | ---: |
| 6 | 50.98 | 0.36–0.80 | 2 |
| 7 | 54.07 | 0.33–0.80 | 2 |
| 8 | 56.52 | 0.33–0.65 | 2 |
| 9 | 58.69 | 0.33–0.65 | 1 |
| 10 | 60.09 | 0.24–0.65 | 1 |

Using *k* = 9 seems to represent the best compromise: it is the lowest value leaving only one cluster with CHI > 0.5, while using *k* = 10 does not substantially improve the result.

> **N.B.** When the number of cases to be classified is high, the 0.5 threshold has to be raised, and it is common to obtain some highly heterogeneous clusters among others.

### Cluster Profiles

The picture below displays the average profile of each cluster ([`05_hclust_profiles.png`](plots_cluster_analysis/05_hclust_profiles.png)). Here, the dashed blue line represents the average of the 136 analyzed players.

![Average profiles of the nine player clusters](plots_cluster_analysis/05_hclust_profiles.png)

The main characteristics of each cluster are summarized in the table below.

| Cluster | Players | CHI | Profile | Pallacanestro Reggiana Players |
| ---: | ---: | ---: | --- | --- |
| 1 | 15 | 0.48 | Most assists, turnovers, and free throws made, along with many fouls drawn | Speedy Smith |
| 2 | 22 | 0.33 | Close to the average in most variables, but few steals and assists | – |
| 3 | 17 | 0.36 | Many assists and turnovers, but few rebounds and below-average scoring | Rob Edwards, Lorenzo Uglietti, Troy Caupain |
| 4 | 25 | 0.37 | Fewest 2-pointers and free throws made, turnovers, and fouls drawn | Luca Severini |
| 5 | 16 | 0.39 | Most offensive and defensive rebounds, along with many blocks, but fewest 3-pointers made | JT Thor, Derek Ogbeide |
| 6 | 10 | 0.65 | Many 2-pointers and free throws made, offensive rebounds, and fouls drawn | – |
| 7 | 18 | 0.42 | Most 3-pointers made, but few rebounds | Jaylen Barford |
| 8 | 5 | 0.44 | Most blocks, 2-pointers made, and fouls drawn, along with many rebounds and turnovers | Jaime Echenique |
| 9 | 8 | 0.40 | Most steals, along with above-average 3-pointers and free throws made | Riccardo Visconti |

Eight out of nine clusters have CHI values ranging from 0.33 to 0.48. The only exception is Cluster 6 (CHI = 0.65), whose heterogeneity is likely due to the presence of players having different roles: Lajae Jones is listed as a shooting guard; RJ Melendez is listed as a power forward; Kelly Olynyk, Guglielmo Caruso, and John Brown are listed as centers.

The ten Pallacanestro Reggiana players included in the analysis are spread across seven out of nine clusters. Most notably, its three most prolific shot blockers per 40 minutes are split into two clusters: JT Thor and Derek Ogbeide are grouped with rebounders and shot blockers such as Mike Tobey and Skylar Spencer (Cluster 5), while Jaime Echenique is grouped with big men who also draw fouls at a high rate and score even more from two-pointers, such as Moses Wright and Ousmane Diop (Cluster 8).

### Dendrogram

The dendrogram below ([`06_hclust_dg.png`](plots_cluster_analysis/06_hclust_dg.png)) displays the hierarchy of clusters and the players featured in each of them. Similarities among players can be evaluated based on the height at which branches merge: the shorter the branches connecting two players, the more similar their profiles. Indeed players in Cluster 2 (having CHI = 0.33, the lowest among all clusters) are merged with short branches, and vice versa for Cluster 6.

![Dendrogram of the hierarchical clustering of players, with nine clusters highlighted](plots_cluster_analysis/06_hclust_dg.png)

The last merge separates Clusters 5, 6, and 8 (generally featuring players who rebound, score from two-pointers, and block shots the most) from all other clusters. Among the latter, Clusters 2 and 4 are in turn separated from Clusters 1, 3, 7, and 9, which generally feature players recording more assists.
