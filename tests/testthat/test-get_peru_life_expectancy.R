# PeruAPIs - Access Peruvian Data via Public APIs and Curated Datasets
# Version 0.1.0
# Copyright (c) 2025 Renzo Caceres Rossi
# Licensed under the MIT License.
# See the LICENSE file in the root directory for full license text.

# get_peru_life_expectancy

library(testthat)

test_that("get_peru_life_expectancy() returns a tibble with correct structure and types", {
  skip_on_cran()
  result <- get_peru_life_expectancy()

  # Structure checks
  expect_s3_class(result, "tbl_df")
  expect_named(result, c("indicator", "country", "year", "value"))

  # Type checks
  expect_type(result$indicator, "character")
  expect_type(result$country, "character")
  expect_type(result$year, "integer")
  expect_type(result$value, "double")
})

test_that("get_peru_life_expectancy() returns only Peru data", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_true(all(result$country == "Peru"))
})

test_that("get_peru_life_expectancy() returns years from 2010 to 2022", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_true(all(result$year %in% 2010:2022))
})

test_that("get_peru_life_expectancy() returns exactly 13 rows", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_equal(nrow(result), 13)
})

test_that("get_peru_life_expectancy() includes the correct indicator label", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_true(all(result$indicator == "Life expectancy at birth, total (years)"))
})

test_that("get_peru_life_expectancy() allows for missing values (NA)", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_true(any(is.na(result$value)) || all(!is.na(result$value)))
})

test_that("get_peru_life_expectancy(): no NA values in year column", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_false(any(is.na(result$year)))
})

test_that("get_peru_life_expectancy(): value column is numeric or NA", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_true(all(is.finite(result$value) | is.na(result$value)))
})

test_that("get_peru_life_expectancy(): years are sorted in descending order", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_equal(result$year, sort(result$year, decreasing = TRUE))
})

test_that("get_peru_life_expectancy(): indicator is consistent across rows", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_equal(length(unique(result$indicator)), 1)
})

test_that("get_peru_life_expectancy(): country is consistent across rows", {
  skip_on_cran()
  result <- get_peru_life_expectancy()
  expect_equal(length(unique(result$country)), 1)
})
