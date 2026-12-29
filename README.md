# The Reliability of Replications: A Study in Computational Reproductions

Nate Breznau, Eike Mark Rinke, Alexander Wuttke and the Crowdsourced Replication Initiative participants

Breznau, N. et al. (2025). The reliability of replications: a study in computational reproductions. *Royal Society Open Science* 12: 241038. [https://doi.org/10.1098/rsos.241038](https://doi.org/10.1098/rsos.241038)

This repository holds the data, code and output for the article. The study is part of the preregistered Crowdsourced Replication Initiative ([Breznau, Rinke and Wuttke 2019](https://osf.io/preprints/socarxiv/6j9qb/)). Eighty-five independent teams attempted a computational reproduction of Brady and Finnigan ([2014](https://journals.sagepub.com/doi/full/10.1177/0003122413513022)), who tested whether immigration undermines support for social policy in rich democracies. Teams were randomly assigned to a transparent group, which received the original article and code, or an opaque group, which received only a description of the methods and results.

Supplementary materials: [Appendix A and B (communications and further tables)](results/Appendix%20For%20Main%20Paper.pdf) and [Appendix C (team code)](results/Breznau%20How%20Many%20Replicators%20Appendix%20C.pdf). The journal's electronic supplementary material is at [https://doi.org/10.6084/m9.figshare.c.7655134](https://doi.org/10.6084/m9.figshare.c.7655134).

## Abstract

This study investigates researcher variability in computational reproduction, an activity for which it is least expected. Eighty-five independent teams attempted numerical replication of results from an original study of policy preferences and immigration. Reproduction teams were randomly grouped into a 'transparent group' receiving original study and code or 'opaque group' receiving only a method and results description and no code. The transparent group mostly verified original results (95.7% same sign and p-value cutoff), while the opaque group had less success (89.3%). Second-decimal place exact numerical reproductions were less common (76.9 and 48.1%). Qualitative investigation of the workflows revealed many causes of error, including mistakes and procedural variations. When curating mistakes, we still find that only the transparent group was reliably successful. Our findings imply a need for transparency, but also more. Institutional checks and less subjective difficulty for researchers 'doing reproduction' would help, implying a need for better training. We also urge increased awareness of complexity in the research process and in 'push button' replications.

## Reproducing the results

The published results were produced in R 4.2.2 on Windows (August 2023; see the `sessionInfo()` at the end of each knitted notebook in that branch), but the entire workflow was rerun December 2026 after some errors were noted in the manuscript. To rebuild the environment and rerun everything:

1. Install R 4.2.2 (and Rtools42 for the few packages built from source) and open `how_many_replicators.Rproj` in RStudio.
2. Run `source("code/00_setup_environment.R")` once. It creates a project library with renv, installs the package versions recorded in the 2023 run from a dated CRAN snapshot, writes `logs/package_versions_check.csv` and updates `renv.lock`.
3. Restart R and run `source("all.R")`. It knits notebooks 01 to 04 in order and writes a log to `logs/`.

After step 2, later users can restore the same environment with `renv::restore()`.

| File | Description |
| --- | --- |
| [`00_Qualitative_Coding.Rmd`](code/00_Qualitative_Coding.html) | Extracts and counts the qualitative error categories by team (`results/qual_out.csv`); not rerun by `all.R` |
| [`01_Data_Prep.Rmd`](code/01_Data_Prep.html) | Prepares and combines the participant survey and the replicated effects by team |
| [`02_Analysis.Rmd`](code/02_Analysis.html) | Correlations and regressions predicting the three reliability measures and the two qualitative categories |
| [`03_Figures.Rmd`](code/03_Figures.html) | Figures and descriptive tables |
| [`04_Correction_Tables.Rmd`](code/04_Correction_Tables.html) | Corrected Table 4, S8 and S9, and comparison with the printed tables (added 2026) |

The three outcome measures are defined as follows. Directional Reproduction (`verif`) is 1 when the replicated odds ratio is on the same side of 1 as the original, when both are not significant at p < 0.05, or when the replication is within 1% of the original. Because odds ratios are asymmetric around 1, the other two measures use a symmetric ratio: the replicated divided by the original odds ratio minus 1 when the replication is larger, and minus the original divided by the replicated plus 1 when it is smaller. Exact Replication (`exact`) is 1 when this ratio is within 0.01 (1%). Replication Error (`deviance_abs`) is its absolute value, capped at 7.

## Participant Replicators

<details>
<summary>Click arrow to see all</summary>

Muna Adem, Jule Adriaans, Esra Akdeniz, Amalia Alvarez-Benjumea, Henrik Andersen, Daniel Auer, Flavio Azevedo, Oke Bahnsen, Ling Bai, Dave Balzer, Paul C. Bauer, Gerrit Bauer, Markus Baumann, Sharon Baute, Verena Benoit, Julian Bernauer, Carl Berning, Anna Berthold, Felix S. Bethke, Thomas Biegert, Katharina Blinzler, Johannes N. Blumenberg, Licia Bobzien, Andrea Bohman, Thijs Bol, Amie Bostic, Zuzanna Brzozowska, Katharina Burgdorf, Kaspar Burger, Kathrin Busch, Juan Castillo, Nathan Chan, Pablo Christmann, Roxanne Connelly, Christian Czymara, Elena Damian, Eline de Rooij, Alejandro Ecker, Achim Edelmann, Christine Eder, Maureen A. Eger, Simon Ellerbrock, Anna Forke, Andrea Forster, Danilo Freire, Chris Gaasendam, Konstantin Gavras, Vernon Gayle, Theresa Gessler, Timo Gnambs, Amélie Godefroidt, Max Grömping, Martin Groß, Stefan Gruber, Tobias Gummer, Andreas Hadjar, Verena Halbherr, Jan Paul Heisig, Sebastian Hellmeier, Stefanie Heyne, Magdalena Hirsch, Mikael Hjerm, Oshrat Hochman, Jan H. Höffler, Andreas Hövermann, Sophia Hunger, Christian Hunkler, Nora Huth, Zsofia Ignacz, Sabine Israel, Laura Jacobs, Jannes Jacobsen, Bastian Jaeger, Sebastian Jungkunz, Nils Jungmann, Jennifer Kanjana, Mathias Kauff, Sayak KhatuaManuel Kleinert, Julia Klinger, Jan-Philipp Kolb, Marta Kołczyńska, John Kuk, Katharina Kunißen, Jennifer Kanjana, Salman Khan, Dafina Kurti, Alexander Langenkamp, Robin Lee, David Liu, Philipp Lersch, Lea-Maria Löbel, Philipp Lutscher, Matthias Mader, Joan Madia, Natalia Malancu, Luis Maldonado, Helge Marahrens, Nicole Martin, Paul Martinez, Jochen Mayerl, Oscar J. Mayorga, Robert McDonnell, Patricia McManus, Kyle McWagner, Cecil Meeusen, Daniel Meierrieks, Jonathan Mellon, Friedolin Merhout, Samuel Merk, Daniel Meyer, Jonathan Mijs, Cristobal Moya, Marcel Neunhoeffer, Daniel Nüst, Olav Nygård, Fabian Ochsenfeld, Gunnar Otte, Anna Pechenkina, Mark Pickup, Christopher Prosser, Louis Raes, Kevin Ralston, Miguel Ramos, Frank Reichert, Leticia Rettore Micheli, Arne Roets, Jonathan Rogers, Guido Ropers, Robin Samuel, Gregor Sand, Constanza Sanhueza Petrarca, Ariela Schachter, Merlin Schaeffer, David Schieferdecker, Elmar Schlueter, Katja Schmidt, Regine Schmidt, Alexander Schmidt-Catran, Claudia Schmiedeberg, Jürgen Schneider, Martijn Schoonvelde, Julia Schulte-Cloos, Sandy Schumann, Reinhard Schunck, Jürgen Schupp, Julian Seuring, Henning Silber, Willem Sleegers, Nico Sonntag, Alexander Staudt, Nadia Steiber, Nils Steiner, Sebastian Sternberg, Dieter Stiers, Dragana Stojmenovska, Nora Storz, Erich Striessnig, Anne-Kathrin Stroppe, Jordan W Suchow, Janna Teltemann, Andrey Tibajev, Brian Tung, Giacomo Vagni, Jasper Van Assche, Meta van der Linden, Jolanda van der Noll, Arno Van Hootegem, Stefan Vogtenhuber, Bogdan Voicu, Fieke Wagemans, Nadja Wehl, Hannah Werner, Brenton Wiernik, Fabian Winter, Christof Wolf, Cary Wu, Yuki Yamada, Nan Zhang, Conrad Ziller, Björn Zakula, Stefan Zins, Tomasz Żółtak
</details>

## Correction to the published article (2026)

In Table 4 of the article and in supplementary Tables S8 and S9, the headings of the first two outcome blocks are swapped. The block printed as "Directional Reproduction" contains the Exact Replication models, and the block printed as "Exact Replication" contains the Directional Reproduction models. The Replication Error block is in the right place. We thank Rich Martinez (Durrty Applied Research Enterprise) for reporting the error.

The models themselves were estimated correctly. The error came from the table export: `02_Analysis.Rmd` collected the models by name order (exact, directional, error), the Word export had no outcome labels, and the labels were added by hand in the order used in the text (directional first). The code now builds the model lists explicitly, labels every exported column and checks that each column has the right dependent variable.

The swap matters for interpretation. The large and significant association with the transparent group (b = 0.24 raw, 0.22 curated, 0.25 trimmed; all p < 0.001) is with **Exact Replication**. The association with **Directional Reproduction** is small and not significant (b = 0.05, 0.04, 0.04). The text around Table 4 and parts of the discussion attribute the coefficients to the wrong outcome and are being corrected with the journal.

Checking the tables turned up another bug. The ratio-based definitions of Exact Replication (within 1% of the original odds ratio) and Replication Error (the absolute difference expressed as a symmetric ratio, capped at 7) described in the article's methods were developed during the third revision (July to August 2023) on the `anon` branch, but were never merged into `main`. The last run on `main` (November 2024) therefore used the older absolute-difference definitions. The published article mixes the two: Table S1, Table 4, S8, S9 and the methods use the ratio definitions, while the abstract and Figure 1 use the absolute ones, and eight cells of Table 4 (four in the Exact Replication block and four in the Replication Error block) come from the absolute run. In December 2026 the ratio coding was merged into `main`, so all tables and figures are now produced with the definitions given in the methods. Every remaining difference between the printed and recomputed tables is listed in [`results/correction/printed_vs_recomputed.csv`](results/correction/printed_vs_recomputed.csv).

Under the ratio definition, about 90% of the opaque group's raw Replication Error comes from two teams (77 and 80) that reported coefficients instead of odds ratios; their effects sit at the cap of 7. The curated results correct these.

The corrected tables are in [`results/correction/`](results/correction/) and are produced by [`code/04_Correction_Tables.Rmd`](code/04_Correction_Tables.Rmd):

| File | Content |
| --- | --- |
| `Table4_raw_corrected.csv` | Table 4, raw results, 85 teams |
| `TableS8_curated_corrected.csv` | Table S8, curated results, 85 teams |
| `TableS9_trimmed_corrected.csv` | Table S9, trimmed results, 81 teams |
| `all_models_full_precision.csv` | all 27 models at full precision |
| `published_printed_values.csv` | coefficients and R² as printed in the article and supplement |
| `printed_vs_recomputed.csv` | printed values compared with the recomputed models, as labelled and with the headings swapped |
