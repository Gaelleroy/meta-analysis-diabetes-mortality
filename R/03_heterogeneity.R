# 03_heterogeneity.R
#
# Heterogeneity statistics and the prediction interval.
#
# The *confidence interval* for the pooled effect answers: how
# precisely do we know the average effect across the studies in hand?
# The *prediction interval* answers: what effect could a new,
# previously-unseen study plausibly show? For underwriting, the
# prediction interval is usually the more honest number because every
# new applicant is, operationally, a "new study".

suppressPackageStartupMessages({
  library(metafor)
})

heterogeneity_stats <- function(fit) {
  list(
    tau2  = fit$tau2,
    I2    = fit$I2,
    H2    = fit$H2,
    Q     = fit$QE,
    Q_df  = fit$k - fit$p,
    Q_p   = fit$QEp
  )
}

prediction_interval <- function(fit) {
  pi <- metafor::predict.rma(fit)
  list(
    lower_log = pi$pi.lb,
    upper_log = pi$pi.ub,
    lower_hr  = exp(pi$pi.lb),
    upper_hr  = exp(pi$pi.ub)
  )
}
