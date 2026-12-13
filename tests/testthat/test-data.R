# Tests for study-level data loading and effect-size transformation.
#
# Run with: testthat::test_dir("tests/testthat")

library(testthat)

source("../../R/01_load_studies.R")

test_that("studies CSV loads with the expected columns and shape", {
  studies <- load_studies("../../data/studies.csv")
  expect_s3_class(studies, "tbl_df")
  expect_gte(nrow(studies), 10)
  expect_true(all(c("author", "year", "hr", "lci", "uci", "yi", "sei",
                    "vi", "region", "study_label") %in% names(studies)))
})

test_that("HR and CI are internally consistent", {
  studies <- load_studies("../../data/studies.csv")
  expect_true(all(studies$lci <= studies$hr))
  expect_true(all(studies$hr <= studies$uci))
  expect_true(all(studies$hr > 0))
})

test_that("log transformation and SE are sensible", {
  studies <- load_studies("../../data/studies.csv")
  # yi should be log(hr), to within numerical precision
  expect_equal(studies$yi, log(studies$hr), tolerance = 1e-10)
  # SE should be positive and finite
  expect_true(all(studies$sei > 0))
  expect_true(all(is.finite(studies$sei)))
  # vi should be sei^2
  expect_equal(studies$vi, studies$sei^2, tolerance = 1e-12)
})

test_that("region assignment covers every study", {
  studies <- load_studies("../../data/studies.csv")
  expect_false(any(is.na(studies$region)))
  expect_true(all(studies$region %in%
                    c("North America", "Oceania", "Europe")))
})
