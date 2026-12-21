# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/game-of-life/canonical-data.json
# File last updated on 2026-12-20

source("./game-of-life.R")
library(testthat)

test_that("live cells with zero live neighbors die", {
  input <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      0, 1, 0,
      0, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      0, 0, 0,
      0, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("live cells with only one live neighbor die", {
  input <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      0, 1, 0,
      0, 1, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      0, 0, 0,
      0, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("live cells with two live neighbors stay alive", {
  input <- matrix(
    # fmt: skip
    c(
      1, 0, 1,
      1, 0, 1,
      1, 0, 1
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      1, 0, 1,
      0, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("live cells with three live neighbors stay alive", {
  input <- matrix(
    # fmt: skip
    c(
      0, 1, 0,
      1, 0, 0,
      1, 1, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      1, 0, 0,
      1, 1, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("dead cells with three live neighbors become alive", {
  input <- matrix(
    # fmt: skip
    c(
      1, 1, 0,
      0, 0, 0,
      1, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      0, 0, 0,
      1, 1, 0,
      0, 0, 0
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("live cells with four or more neighbors die", {
  input <- matrix(
    # fmt: skip
    c(
      1, 1, 1,
      1, 1, 1,
      1, 1, 1
    ),
    nrow = 3,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      1, 0, 1,
      0, 0, 0,
      1, 0, 1
    ),
    nrow = 3,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})

test_that("bigger matrix", {
  input <- matrix(
    # fmt: skip
    c(
      1, 1, 0, 1, 1, 0, 0, 0,
      1, 0, 1, 1, 0, 0, 0, 0,
      1, 1, 1, 0, 0, 1, 1, 1,
      0, 0, 0, 0, 0, 1, 1, 0,
      1, 0, 0, 0, 1, 1, 0, 0,
      1, 1, 0, 0, 0, 1, 1, 1,
      0, 0, 1, 0, 1, 0, 0, 1,
      1, 0, 0, 0, 0, 0, 1, 1
    ),
    nrow = 8,
    byrow = TRUE
  )
  expected <- matrix(
    # fmt: skip
    c(
      1, 1, 0, 1, 1, 0, 0, 0,
      0, 0, 0, 0, 0, 1, 1, 0,
      1, 0, 1, 1, 1, 1, 0, 1,
      1, 0, 0, 0, 0, 0, 0, 1,
      1, 1, 0, 0, 1, 0, 0, 1,
      1, 1, 0, 1, 0, 0, 0, 1,
      1, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 1
    ),
    nrow = 8,
    byrow = TRUE
  )
  expect_equal(tick(input), expected)
})
