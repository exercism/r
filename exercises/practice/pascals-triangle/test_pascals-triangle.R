# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/pascals-triangle/canonical-data.json
# File last updated on 2026-12-19

source("./pascals-triangle.R")
library(testthat)

test_that("zero rows", {
  expected <- list()
  expect_equal(pascals_triangle(0), expected)
})

test_that("single row", {
  expected <- list(1)
  expect_equal(pascals_triangle(1), expected)
})

test_that("two rows", {
  expected <- list(1, c(1, 1))
  expect_equal(pascals_triangle(2), expected)
})

test_that("three rows", {
  expected <- list(
    1,
    c(1, 1),
    c(1, 2, 1)
  )
  expect_equal(pascals_triangle(3), expected)
})

test_that("four rows", {
  expected <- list(
    1,
    c(1, 1),
    c(1, 2, 1),
    c(1, 3, 3, 1)
  )
  expect_equal(pascals_triangle(4), expected)
})

test_that("five rows", {
  expected <- list(
    1,
    c(1, 1),
    c(1, 2, 1),
    c(1, 3, 3, 1),
    c(1, 4, 6, 4, 1)
  )
  expect_equal(pascals_triangle(5), expected)
})

test_that("six rows", {
  expected <- list(
    1,
    c(1, 1),
    c(1, 2, 1),
    c(1, 3, 3, 1),
    c(1, 4, 6, 4, 1),
    c(1, 5, 10, 10, 5, 1)
  )
  expect_equal(pascals_triangle(6), expected)
})

test_that("ten rows", {
  expected <- list(
    1,
    c(1, 1),
    c(1, 2, 1),
    c(1, 3, 3, 1),
    c(1, 4, 6, 4, 1),
    c(1, 5, 10, 10, 5, 1),
    c(1, 6, 15, 20, 15, 6, 1),
    c(1, 7, 21, 35, 35, 21, 7, 1),
    c(1, 8, 28, 56, 70, 56, 28, 8, 1),
    c(1, 9, 36, 84, 126, 126, 84, 36, 9, 1)
  )
  expect_equal(pascals_triangle(10), expected)
})

# Additional tests for this track

test_that("negative rows", {
  expect_error(pascals_triangle(-1))
})

test_that("null/no rows", {
  expect_error(pascals_triangle(NULL))
})
