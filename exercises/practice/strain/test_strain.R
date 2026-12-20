# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/strain/canonical-data.json
# File last updated on 2026-12-20

source("./strain.R")
library(testthat)

test_that("keep on empty list returns empty list", {
  input <- c()
  predicate <- \(x) TRUE
  expect_length(keep(input, predicate), 0)
})

test_that("keeps everything", {
  input <- c(1, 3, 5)
  predicate <- \(x) TRUE
  expected <- c(1, 3, 5)
  expect_equal(keep(input, predicate), expected)
})

test_that("keeps nothing", {
  input <- c(1, 3, 5)
  predicate <- \(x) FALSE
  expect_length(keep(input, predicate), 0)
})

test_that("keeps first and last", {
  input <- c(1, 2, 3)
  predicate <- \(x) x %% 2 == 1
  expected <- c(1, 3)
  expect_equal(keep(input, predicate), expected)
})

test_that("keeps neither first nor last", {
  input <- c(1, 2, 3)
  predicate <- \(x) x %% 2 == 0
  expected <- c(2)
  expect_equal(keep(input, predicate), expected)
})

test_that("keeps strings", {
  input <- c("apple", "zebra", "banana", "zombies", "cherimoya", "zealot")
  predicate <- \(x) startsWith(x, "z")
  expected <- c("zebra", "zombies", "zealot")
  expect_equal(keep(input, predicate), expected)
})

test_that("keeps lists", {
  input <- list(
    c(1, 2, 3),
    c(5, 5, 5),
    c(5, 1, 2),
    c(2, 1, 2),
    c(1, 5, 2),
    c(2, 2, 1),
    c(1, 2, 5)
  )
  predicate <- \(x) 5 %in% x
  expected <- list(c(5, 5, 5), c(5, 1, 2), c(1, 5, 2), c(1, 2, 5))
  expect_equal(keep(input, predicate), expected)
})

test_that("discard on empty list returns empty list", {
  input <- c()
  predicate <- \(x) TRUE
  expect_length(discard(input, predicate), 0)
})

test_that("discards everything", {
  input <- c(1, 3, 5)
  predicate <- \(x) TRUE
  expect_length(discard(input, predicate), 0)
})

test_that("discards nothing", {
  input <- c(1, 3, 5)
  predicate <- \(x) FALSE
  expected <- c(1, 3, 5)
  expect_equal(discard(input, predicate), expected)
})

test_that("discards first and last", {
  input <- c(1, 2, 3)
  predicate <- \(x) x %% 2 == 1
  expected <- c(2)
  expect_equal(discard(input, predicate), expected)
})

test_that("discards neither first nor last", {
  input <- c(1, 2, 3)
  predicate <- \(x) x %% 2 == 0
  expected <- c(1, 3)
  expect_equal(discard(input, predicate), expected)
})

test_that("discards strings", {
  input <- c("apple", "zebra", "banana", "zombies", "cherimoya", "zealot")
  predicate <- \(x) startsWith(x, "z")
  expected <- c("apple", "banana", "cherimoya")
  expect_equal(discard(input, predicate), expected)
})

test_that("discards lists", {
  input <- list(
    c(1, 2, 3),
    c(5, 5, 5),
    c(5, 1, 2),
    c(2, 1, 2),
    c(1, 5, 2),
    c(2, 2, 1),
    c(1, 2, 5)
  )
  predicate <- \(x) 5 %in% x
  expected <- list(c(1, 2, 3), c(2, 1, 2), c(2, 2, 1))
  expect_equal(discard(input, predicate), expected)
})
