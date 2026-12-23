library(arrow)
library(dplyr)
library(lubridate)
library(ggplot2)
library(fixest)

dirs <- c(
  "data",
  "data/raw",
  "data/analysis",
  "results",
  "results/figures",
  "results/tables",
  "results/log"
)

for (dir in dirs) {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
}

log_file <- file("results/log/main.txt", open = "wt")
sink(log_file)
sink(log_file, type = "message")

run_script <- function(path) {
  source(path, echo = TRUE, keep.source = TRUE, max.deparse.length = Inf)
}

run_script("code/download_raw_data.R")
run_script("code/create_analysis_data.R")
run_script("code/analyze_data.R")

sink(type = "message")
sink()
close(log_file)
