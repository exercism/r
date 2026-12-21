# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/gigasecond/canonical-data.json
# File last updated on 2026-12-20

source("./gigasecond.R")
library(testthat)

test_that("date only specification of time", {
  moment <- as.POSIXct("2011-04-25", tz = "UTC")
  expected <- as.POSIXct("2043-01-01 01:46:40", tz = "UTC")
  expect_equal(add_gigasecond(moment), expected)
})

test_that("second test for date only specification of time", {
  moment <- as.POSIXct("1977-06-13", tz = "UTC")
  expected <- as.POSIXct("2009-02-19 01:46:40", tz = "UTC")
  expect_equal(add_gigasecond(moment), expected)
})

test_that("third test for date only specification of time", {
  moment <- as.POSIXct("1959-07-19", tz = "UTC")
  expected <- as.POSIXct("1991-03-27 01:46:40", tz = "UTC")
  expect_equal(add_gigasecond(moment), expected)
})

test_that("full time specified", {
  moment <- as.POSIXct("2015-01-24 22:00:00", tz = "UTC")
  expected <- as.POSIXct("2046-10-02 23:46:40", tz = "UTC")
  expect_equal(add_gigasecond(moment), expected)
})

test_that("full time with day roll-over", {
  moment <- as.POSIXct("2015-01-24 23:59:59", tz = "UTC")
  expected <- as.POSIXct("2046-10-03 01:46:39", tz = "UTC")
  expect_equal(add_gigasecond(moment), expected)
})
