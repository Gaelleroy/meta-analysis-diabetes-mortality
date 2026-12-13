# Protocol: Pooled All-Cause Mortality in Type 2 Diabetes

**Version 1.0.** Pre-specified before any pooled results were produced.

## Objective

Produce a pooled estimate of the adjusted hazard ratio for all-cause
mortality in adults with type 2 diabetes versus adults without
diabetes, using a compiled set of published cohort studies. Report
the pooled HR with its confidence interval, its prediction interval,
and the drivers of between-study heterogeneity.

## Eligibility (as applied to the compiled dataset)

- Prospective cohort studies of adults.
- Reported adjusted hazard ratio for all-cause mortality.
- Diabetes defined by medical history, HbA1c, or physician diagnosis.
- Published in English, peer-reviewed.

## Effect size

- Primary metric: log hazard ratio.
- Standard error derived from the 95% confidence interval as
  `(log(uci) - log(lci)) / (2 * 1.96)`.
- Pooled on the log scale; back-transformed for reporting.

## Pooling model

- Random-effects model (`metafor::rma`).
- Between-study variance estimated by REML.
- Confidence interval on the pooled estimate: Knapp-Hartung adjustment.
- Prediction interval reported alongside the CI.

## Heterogeneity

- I-squared, tau-squared, Cochran Q.
- Interpretation thresholds (per Cochrane Handbook):
  - 0 to 40%: unimportant
  - 30 to 60%: moderate
  - 50 to 90%: substantial
  - 75 to 100%: considerable

## Publication bias

- Funnel plot inspection.
- Egger regression test.
- Trim-and-fill as sensitivity (not a correction).

## Meta-regression

Pre-specified moderators:

1. Mean age at baseline (continuous).
2. Follow-up duration in years (continuous).
3. Region (Europe vs North America vs Oceania).

No post-hoc moderator will be added.

## Deliverables

- `reports/diabetes-mortality-meta.qmd` rendered to HTML.
- Forest plot, funnel plot, meta-regression bubble plots.
- A short underwriter-facing summary paragraph with pooled HR,
  prediction interval, and the most important moderator.

## Not in scope

- Individual-patient-data meta-analysis.
- Stratified pooling by sex (reported in some papers, not all).
- Cause-specific mortality (cardiovascular, cancer) as separate
  endpoints.
