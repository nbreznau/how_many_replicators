# -----------------------------------------------------------------------------
# 00_setup_environment.R
#
# Rebuilds the R environment that produced the published results, so that the
# corrected tables come from the same software as the original run.
#
# The published tables, Table S1 and Figure 1 rest on the ratio definitions of
# Exact Replication and Replication Error, which were last run on the `anon`
# branch in August 2023 (merged into main in December 2026). The versions below
# are taken from the sessionInfo() at the end of the knitted notebooks on that
# branch (01_Data_Prep.html, 02_Analysis.html, 03_Figures.html: R 4.2.2,
# Windows 10). 01_Data_Prep estimates the statistics-skill and difficulty scores
# with a lavaan CFA, so the lavaan version in particular should match.
#
# Run once, from the project root (open how_many_replicators.Rproj), in R 4.2.2:
#   source("code/00_setup_environment.R")
# then restart R and run all.R.
#
# Most packages install as Windows binaries from the dated snapshot. A few of
# the recorded versions are older than the snapshot and are built from source;
# for those, Rtools42 must be installed
# (https://cran.r-project.org/bin/windows/Rtools/rtools42/rtools.html).
# -----------------------------------------------------------------------------

required_r <- "4.2.2"

if (getRversion() != required_r) {
  msg <- sprintf(paste0(
    "This project was last run in R %s; you are running R %s.\n",
    "Install R %s (https://cran.r-project.org/bin/windows/base/old/%s/) and select it in\n",
    "RStudio (Tools > Global Options > General > R version), then run this script again.\n",
    "To continue anyway, set options(hmr.allow_other_r = TRUE) and source this file again."),
    required_r, getRversion(), required_r, required_r)
  if (!isTRUE(getOption("hmr.allow_other_r"))) stop(msg, call. = FALSE)
  warning(msg, call. = FALSE)
}

# Posit Package Manager snapshot of CRAN close to the recorded versions.
# It serves Windows binaries for R 4.2.
snapshot_repo <- "https://packagemanager.posit.co/cran/2023-03-31"
options(repos = c(CRAN = snapshot_repo))

# Check that R can reach the snapshot before installing anything. R on Windows
# has two download methods; behind some proxies or certificate setups only one
# of them works, so try both and keep the one that does.
test_url <- paste0(snapshot_repo, "/src/contrib/PACKAGES")
reachable <- FALSE
for (m in c("libcurl", "wininet")) {
  ok <- tryCatch({
    suppressWarnings(download.file(test_url, tempfile(), method = m, quiet = TRUE))
    TRUE
  }, error = function(e) {
    message("Download method '", m, "' failed: ", conditionMessage(e))
    FALSE
  })
  if (ok) {
    options(download.file.method = m)
    message("Using download method '", m, "'.")
    reachable <- TRUE
    break
  }
}
if (!reachable) {
  stop("R cannot reach ", snapshot_repo, ".\n",
       "Check your internet connection, VPN or proxy settings in this R version ",
       "(Sys.getenv(c('http_proxy', 'https_proxy'))), then run this script again.",
       call. = FALSE)
}

# renv 0.17 (from the 2023 snapshot) looks for archived Windows binaries on
# MRAN, which Microsoft shut down in 2023; its address now fails the
# certificate check. Turn that lookup off so renv uses the Posit snapshot and
# CRAN archive instead. The environment variable keeps it off after restarts.
Sys.setenv(RENV_CONFIG_MRAN_ENABLED = "FALSE")
options(renv.config.mran.enabled = FALSE)
if (file.exists(".Renviron")) {
  renviron <- readLines(".Renviron")
} else {
  renviron <- character()
}
if (!any(grepl("^RENV_CONFIG_MRAN_ENABLED", renviron))) {
  writeLines(c(renviron, "RENV_CONFIG_MRAN_ENABLED=FALSE"), ".Renviron")
}

if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv")

# Project library (renv/ and .Rprofile are git-ignored; renv.lock is tracked)
if (!file.exists("renv/activate.R")) {
  renv::init(bare = TRUE, restart = FALSE)
} else {
  source("renv/activate.R")
}
options(repos = c(CRAN = snapshot_repo), renv.config.mran.enabled = FALSE)

# Packages attached in the 2023 run, plus the ones that shape the output of
# sjPlot::tab_model and rmarkdown, with their recorded versions.
pinned <- c(
  # attached in 01_Data_Prep / 02_Analysis / 03_Figures (anon branch, 2023)
  pacman      = "0.5.1",
  readstata13 = "0.10.0",
  dplyr       = "1.1.1",
  readr       = "2.1.4",
  lattice     = "0.20-45",
  tidyr       = "1.3.0",
  readxl      = "1.4.2",
  knitr       = "1.42",
  boot        = "1.3-28",
  ragg        = "1.2.5",
  kableExtra  = "1.3.4",
  lavaan      = "0.6-13",
  lavaanPlot  = "0.6.2",
  ggplot2     = "3.4.1",
  ggpubr      = "0.5.0",
  Matrix      = "1.5-1",
  lme4        = "1.1-31",
  jtools      = "2.2.1",
  sjPlot      = "2.8.12",
  sjmisc      = "2.8.9",
  sjlabelled  = "1.2.0",
  rvest       = "1.0.3",
  see         = "0.7.4",
  ggtext      = "0.1.2",
  specr       = "1.0.0",
  extrafont   = "0.19",
  ggridges    = "0.5.4",
  # loaded via namespace; these determine tab_model and rendering output
  rmarkdown   = "2.19",
  here        = "1.0.1",
  insight     = "0.19.1",
  parameters  = "0.20.1",
  performance = "0.10.2",
  datawizard  = "0.6.5",
  bayestestR  = "0.13.0",
  effectsize  = "0.8.2",
  ggeffects   = "1.1.4",
  sjstats     = "0.18.2",
  broom       = "1.0.4"
)

renv::install(paste0(names(pinned), "@", pinned), prompt = FALSE)

# 00_Qualitative_Coding.Rmd (run in 2021, R 4.1.0) also needs these; they are
# installed from the same snapshot but not pinned, because that notebook only
# produces results/qual_out.csv and is not re-run by all.R.
renv::install(c("tidyverse", "readtext"), prompt = FALSE)

# Check what is installed against the recorded versions
installed <- sapply(names(pinned), function(p) {
  tryCatch(as.character(packageVersion(p)), error = function(e) NA_character_)
})
check <- data.frame(package = names(pinned), recorded = unname(pinned),
                    installed = unname(installed),
                    match = mapply(function(r, i) !is.na(i) && package_version(r) == package_version(i),
                                   unname(pinned), unname(installed)))
dir.create("logs", showWarnings = FALSE)
write.csv(check, file.path("logs", "package_versions_check.csv"), row.names = FALSE)
print(check, row.names = FALSE)

if (all(check$match %in% TRUE)) {
  message("All pinned packages match the 2023 run.")
} else {
  warning("Some packages differ from the 2023 run; see logs/package_versions_check.csv",
          call. = FALSE)
}

# Write the lockfile for this environment
renv::snapshot(type = "all", prompt = FALSE)
message("renv.lock updated. Restart R, then run source('all.R').")
