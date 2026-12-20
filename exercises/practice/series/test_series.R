# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/series/canonical-data.json
# File last updated on 2026-12-19

source("./series.R")
library(testthat)

test_that("slices of one from one", {
  series <- "1"
  slice_length <- 1
  expected <- c("1")
  expect_equal(slices(series, slice_length), expected)
})

test_that("slices of one from two", {
  series <- "12"
  slice_length <- 1
  expected <- c("1", "2")
  expect_equal(slices(series, slice_length), expected)
})

test_that("slices of two", {
  series <- "35"
  slice_length <- 2
  expected <- c("35")
  expect_equal(slices(series, slice_length), expected)
})

test_that("slices of two overlap", {
  series <- "9142"
  slice_length <- 2
  expected <- c("91", "14", "42")
  expect_equal(slices(series, slice_length), expected)
})

test_that("slices can include duplicates", {
  series <- "777777"
  slice_length <- 3
  expected <- c("777", "777", "777", "777")
  expect_equal(slices(series, slice_length), expected)
})

test_that("slices of a long series", {
  series <- "918493904243"
  slice_length <- 5
  expected <- c(
    "91849",
    "18493",
    "84939",
    "49390",
    "93904",
    "39042",
    "90424",
    "04243"
  )
  expect_equal(slices(series, slice_length), expected)
})

test_that("slice length is too large", {
  series <- "12345"
  slice_length <- 6
  expect_error(slices(series, slice_length))
})

test_that("slice length is way too large", {
  series <- "12345"
  slice_length <- 42
  expect_error(slices(series, slice_length))
})

test_that("slice length cannot be zero", {
  series <- "12345"
  slice_length <- 0
  expect_error(slices(series, slice_length))
})

test_that("slice length cannot be negative", {
  series <- "123"
  slice_length <- -1
  expect_error(slices(series, slice_length))
})

test_that("empty series is invalid", {
  series <- ""
  slice_length <- 1
  expect_error(slices(series, slice_length))
})
