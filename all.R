# -----------------------------------------------------------------------------
# all.R: runs the full workflow and writes a log to logs/
#
# First time only: source("code/00_setup_environment.R") in R 4.2.2, restart R.
# Then, from the project root (open how_many_replicators.Rproj):
#   source("all.R")
#
# Steps (each notebook is knitted to HTML next to its .Rmd):
#   01_Data_Prep.Rmd       -> data/data.Rdata, data/cri_team.RDS
#   02_Analysis.Rmd        -> data/data_figs.Rdata,
#                             results/Reg_Table_*.doc, results/Tbl9_*.csv
#   03_Figures.Rmd         -> results/Fig*.png, results/Tbl1.csv, team_summary.csv
#   04_Correction_Tables.Rmd -> results/correction/* (corrected Table 4, S8, S9)
#
# 00_Qualitative_Coding.Rmd is not re-run: it only turns the hand-coded
# results/dataout_print.xlsx into results/qual_out.csv and was last run in 2021.
# Set run_qualitative <- TRUE to include it.
# -----------------------------------------------------------------------------

run_qualitative <- FALSE
run_figures     <- TRUE

if (!file.exists("how_many_replicators.Rproj")) {
  stop("Run all.R from the project root (open how_many_replicators.Rproj first).", call. = FALSE)
}

dir.create("logs", showWarnings = FALSE)
log_file <- file.path("logs", paste0("run_", format(Sys.time(), "%Y-%m-%d_%H%M"), ".log"))
log_con <- file(log_file, open = "wt")
sink(log_con, split = TRUE)
sink(log_con, type = "message")

cat("how_many_replicators full run\n")
cat("Started: ", format(Sys.time()), "\n")
cat("R: ", R.version.string, "\n")
cat("Working directory: ", getwd(), "\n")
if (requireNamespace("renv", quietly = TRUE)) {
  cat("renv project: ", !is.null(renv::project()), "\n")
}
if (getRversion() != "4.2.2") {
  cat("WARNING: R version differs from the 2023 run that produced the published results (4.2.2).\n")
}

steps <- c(
  if (run_qualitative) "00_Qualitative_Coding.Rmd",
  "01_Data_Prep.Rmd",
  "02_Analysis.Rmd",
  if (run_figures) "03_Figures.Rmd",
  "04_Correction_Tables.Rmd"
)

status <- data.frame(step = steps, ok = NA, seconds = NA, error = "", stringsAsFactors = FALSE)

for (i in seq_along(steps)) {
  f <- steps[i]
  cat("\n==================================================\n")
  cat("Rendering", f, "at", format(Sys.time()), "\n")
  cat("==================================================\n")
  t0 <- Sys.time()
  fmt <- if (f == "04_Correction_Tables.Rmd") "all" else NULL
  res <- tryCatch({
    rmarkdown::render(file.path("code", f), output_format = fmt,
                      envir = new.env(), quiet = TRUE)
    TRUE
  }, error = function(e) {
    cat("ERROR in", f, ":", conditionMessage(e), "\n")
    status$error[i] <<- conditionMessage(e)
    FALSE
  })
  status$ok[i] <- res
  status$seconds[i] <- round(as.numeric(difftime(Sys.time(), t0, units = "secs")), 1)
  if (!res && f %in% c("01_Data_Prep.Rmd", "02_Analysis.Rmd")) {
    cat("Stopping: later steps depend on", f, "\n")
    break
  }
}

cat("\n==================================================\n")
cat("Summary\n")
print(status, row.names = FALSE)

# Key output checks (read back from the files just written)
corr_dir <- file.path("results", "correction")
if (file.exists(file.path(corr_dir, "all_models_full_precision.csv"))) {
  co <- read.csv(file.path(corr_dir, "all_models_full_precision.csv"))
  key <- co[co$group == "Pooled" & co$term == "exp", c("data", "outcome", "estimate", "se", "p", "n", "r2")]
  cat("\nTreatment (TG) coefficient in the pooled models:\n")
  print(key, row.names = FALSE, digits = 4)
  sm <- read.csv(file.path(corr_dir, "printed_vs_recomputed_summary.csv"))
  cat("\nPrinted tables vs recomputed models (max abs coefficient difference):\n")
  print(sm, row.names = FALSE)
}
if (file.exists(file.path("results", "Tbl1.csv"))) {
  cat("\nresults/Tbl1.csv (descriptives, supplementary Table S1):\n")
  print(read.csv(file.path("results", "Tbl1.csv")), row.names = FALSE)
}

cat("\nFinished: ", format(Sys.time()), "\n\n")
print(sessionInfo())

sink(type = "message")
sink()
close(log_con)
message("Log written to ", log_file)
