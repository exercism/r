# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/matrix/canonical-data.json
# File last updated on 2026-12-19

source("./matrix.R")
library(testthat)
test_that("extract row from one number matrix", {
  input <- "1"
  expected <- c(1)
  expect_equal(matrix_row(input, 1), expected)
})

test_that("can extract row", {
  input <- "1 2\n3 4"
  expected <- c(3, 4)
  expect_equal(matrix_row(input, 2), expected)
})

test_that("extract row where numbers have different widths", {
  input <- "1 2\n10 20"
  expected <- c(10, 20)
  expect_equal(matrix_row(input, 2), expected)
})

test_that("can extract row from non-square matrix with no corresponding column", {
  input <- "1 2 3\n4 5 6\n7 8 9\n8 7 6"
  expected <- c(8, 7, 6)
  expect_equal(matrix_row(input, 4), expected)
})

test_that("extract column from one number matrix", {
  input <- "1"
  expected <- c(1)
  expect_equal(matrix_col(input, 1), expected)
})

test_that("can extract column", {
  input <- "1 2 3\n4 5 6\n7 8 9"
  expected <- c(3, 6, 9)
  expect_equal(matrix_col(input, 3), expected)
})

test_that("can extract column from non-square matrix with no corresponding row", {
  input <- "1 2 3 4\n5 6 7 8\n9 8 7 6"
  expected <- c(4, 8, 6)
  expect_equal(matrix_col(input, 4), expected)
})

test_that("extract column where numbers have different widths", {
  input <- "89 1903 3\n18 3 1\n9 4 800"
  expected <- c(1903, 3, 4)
  expect_equal(matrix_col(input, 2), expected)
})
