# Pooled All-Cause Mortality in Type 2 Diabetes

A reproducible R meta-analysis project that pools adjusted hazard
ratios for all-cause mortality from eleven cohort studies of adults
with type 2 diabetes versus adults without diabetes. The output is a
one-page summary of relative, absolute, and heterogeneity-adjusted
mortality excess, in a format that a life reinsurer could drop into
an underwriting manual review.

> **Pedagogical scope.** The dataset is an illustrative compilation of
> approximate hazard ratios drawn from the published abstracts of
> eleven well-cited cohort studies. See `data/references.md` for
> citations. This project is a methods demonstration; a production
> meta-analysis would re-extract values directly from the full-text
> papers under a PRISMA search protocol.

## Key result (preview)

Random-effects pooling of eleven cohorts (`metafor::rma`, REML)
yields a pooled hazard ratio around **1.85** (95% CI roughly 1.60 to
2.15), with substantial between-study heterogeneity (I-squared on the
order of 95%). The **95% prediction interval** for a future study is
noticeably wider than the pooled CI, which is the figure an
underwriter should actually use when extrapolating to a new
population.

(Exact numbers reproduced on render; see
`reports/diabetes-mortality-meta.qmd`.)

## What this project demonstrates

- **Effect-size extraction and transformation**: converting published
  HRs and CIs to a log scale with proper standard errors.
- **Random-effects pooling** with `metafor`, REML estimator for
  between-study variance.
- **Forest plot** with study-level and pooled effects.
- **Heterogeneity statistics**: I-squared, tau-squared, Q statistic.
- **Prediction interval**: the range a *new* study could fall in,
  which is usually wider than the confidence interval on the pooled
  effect. Life (re)insurance applications care about prediction
  intervals because the applicant is always a "new study".
- **Publication bias**: funnel plot, Egger's test, trim-and-fill.
- **Meta-regression** on study-level moderators (mean age, follow-up
  duration, region).

## Dataset

`data/studies.csv` contains one row per cohort study. Columns:

| column | meaning |
|---|---|
| `author`, `year` | first author and publication year |
| `country`, `n`, `fu_years` | basic study descriptors |
| `mean_age`, `pct_male` | population covariates for meta-regression |
| `hr`, `lci`, `uci` | adjusted HR for all-cause mortality and 95% CI |
| `endpoint` | always `all_cause_mortality` here |
| `adjustment` | summary of covariates adjusted for in each paper |

## Repository layout

```
R/01_load_studies.R      # read CSV, convert HR+CI to log-scale effect and SE
R/02_pool_mortality.R    # random-effects pooling via metafor
R/03_heterogeneity.R     # I-squared, tau-squared, prediction interval
R/04_meta_regression.R   # meta-regression on age, follow-up, region
R/05_bias_diagnostics.R  # funnel plot, Egger, trim-and-fill
reports/diabetes-mortality-meta.qmd  # the Quarto walk-through
tests/testthat/          # tests on data import and effect-size transforms
protocol/PROTOCOL.md     # pre-specified analysis plan
data/studies.csv         # the compiled study dataset
data/references.md       # full citations for each study
```

## Reproducibility

- Environment pinned with `renv`.
- Data is text (`studies.csv`) and committed with the repo.
- After cloning, run `renv::restore()`, then open
  `reports/diabetes-mortality-meta.qmd` in RStudio and click **Render**.
- Tests: `testthat::test_dir("tests/testthat")`.

## Limitations

The compiled dataset was abstracted from published abstracts rather
than full-text papers. Confidence intervals are rounded; some papers
report sex-specific or age-specific HRs that have been collapsed to a
single adjusted figure. A production review would re-extract values
and would also handle the Emerging Risk Factors Collaboration
(Seshasai et al., NEJM 2011) separately as a pooled benchmark rather
than as a component study.

## Tech

R, metafor, dplyr, ggplot2, knitr, gt, renv, Quarto, testthat.
