# 02_pool_mortality.R
#
# Random-effects pooling using metafor. REML estimator for tau^2
# (standard choice), Knapp-Hartung adjustment for the CI on the
# pooled effect (better small-sample coverage than DerSimonian-Laird).

suppressPackageStartupMessages({
  library(metafor)
})

pool_random <- function(studies) {
  metafor::rma(
    yi = yi, vi = vi,
    data = studies,
    method = "REML",
    test = "knha"
  )
}

# Back-transform the pooled estimate and its interval to the HR scale.
pooled_hr <- function(fit) {
  list(
    hr   = exp(fit$b)[1, 1],
    lci  = exp(fit$ci.lb),
    uci  = exp(fit$ci.ub),
    pval = fit$pval
  )
}
