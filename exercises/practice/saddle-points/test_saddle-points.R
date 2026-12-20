# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/saddle-points/canonical-data.json
# File last updated on 2026-12-19

source("./saddle-points.R")
library(testthat)

test_that("Can identify single saddle point", {
  input <- matrix(
    c(9, 8, 7, 5, 3, 2, 6, 6, 7),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(2),
    col = c(1)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify that empty matrix has no saddle points", {
  input <- matrix(nrow = 0, ncol = 0)
  expected <- data.frame(row = numeric(), col = numeric())
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify lack of saddle points when there are none", {
  input <- matrix(
    c(1, 2, 3, 3, 1, 2, 2, 3, 1),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(row = numeric(), col = numeric())
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify multiple saddle points in a column", {
  input <- matrix(
    c(4, 5, 4, 3, 5, 5, 1, 5, 4),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(1, 2, 3),
    col = c(2, 2, 2)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify multiple saddle points in a row", {
  input <- matrix(
    c(6, 7, 8, 5, 5, 5, 7, 5, 6),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(2, 2, 2),
    col = c(1, 2, 3)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify saddle point in bottom right corner", {
  input <- matrix(
    c(8, 7, 9, 6, 7, 6, 3, 2, 5),
    nrow = 3,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(3),
    col = c(3)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify saddle points in a non square matrix", {
  input <- matrix(
    c(3, 1, 3, 3, 2, 4),
    nrow = 2,
    ncol = 3,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(1, 1),
    col = c(1, 3)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify that saddle points in a single column matrix are those with the minimum value", {
  input <- matrix(
    c(2, 1, 4, 1),
    nrow = 4,
    ncol = 1,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(2, 4),
    col = c(1, 1)
  )
  expect_equal(saddle_point(input), expected)
})

test_that("Can identify that saddle points in a single row matrix are those with the maximum value", {
  input <- matrix(
    c(2, 5, 3, 5),
    nrow = 1,
    ncol = 4,
    byrow = TRUE
  )
  expected <- data.frame(
    row = c(1, 1),
    col = c(2, 4)
  )
  expect_equal(saddle_point(input), expected)
})
