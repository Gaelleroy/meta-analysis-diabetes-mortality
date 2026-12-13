# 01_load_studies.R
#
# Read the study-level CSV and convert each study's hazard ratio and
# 95% CI into a log-scale effect size and standard error. This is the
# canonical input format for `metafor::rma`.
#
# log(HR) is approximately normally distributed, which is why we pool
# on the log scale and back-transform at the end. The standard error
# is recovered from the CI under the assumption that CI = est ± 1.96*SE
# on the log scale.

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
})

load_studies <- function(path = "data/studies.csv") {
  readr::read_csv(path, show_col_types = FALSE) |>
    dplyr::mutate(
      yi = log(hr),
      sei = (log(uci) - log(lci)) / (2 * 1.96),
      vi  = sei^2,
      region = dplyr::case_when(
        country %in% c("USA") ~ "North America",
        country %in% c("Australia") ~ "Oceania",
        TRUE ~ "Europe"
      ),
      study_label = paste0(author, " (", year, ")")
    )
}
