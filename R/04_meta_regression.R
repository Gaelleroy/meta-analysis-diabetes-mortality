# 04_meta_regression.R
#
# Meta-regression explores whether study-level moderators explain
# heterogeneity. Each moderator is added to the random-effects model
# as a fixed-effect covariate. The residual tau^2 compared to the
# unmoderated model tells you how much heterogeneity the covariate
# absorbed.

suppressPackageStartupMessages({
  library(metafor)
})

meta_regression <- function(studies, moderator) {
  moderator <- rlang::enexpr(moderator)
  f <- as.formula(paste0("~ ", rlang::as_label(moderator)))
  metafor::rma(yi = yi, vi = vi, mods = f, data = studies,
               method = "REML", test = "knha")
}

meta_regression_all <- function(studies) {
  list(
    mean_age  = metafor::rma(yi, vi, mods = ~ mean_age, data = studies,
                             method = "REML", test = "knha"),
    fu_years  = metafor::rma(yi, vi, mods = ~ fu_years, data = studies,
                             method = "REML", test = "knha"),
    region    = metafor::rma(yi, vi, mods = ~ factor(region),
                             data = studies, method = "REML", test = "knha")
  )
}
