# 05_bias_diagnostics.R
#
# Small-study and publication-bias diagnostics.
#
#   funnel plot: effect size vs standard error. Asymmetry is the
#     visual signal of small-study bias (small studies with null
#     results tend to go unpublished).
#
#   Egger test: regression of standardized effect on precision; a
#     significant intercept is the formal test for funnel asymmetry.
#
#   trim-and-fill: a sensitivity method that imputes "missing" studies
#     to produce a symmetric funnel. Treat the adjusted estimate as
#     a sensitivity, not a correction.

suppressPackageStartupMessages({
  library(metafor)
})

egger_test <- function(fit) {
  metafor::regtest(fit, model = "lm")
}

trim_and_fill <- function(fit) {
  metafor::trimfill(fit)
}
