# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/change/canonical-data.json
# File last updated on 2026-12-19

source("./change.R")
library(testthat)

test_that("change for 1 cent", {
  coins <- c(1, 5, 10, 25)
  target <- 1
  expected <- c(1)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("single coin change", {
  coins <- c(1, 5, 10, 25, 100)
  target <- 25
  expected <- c(25)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("multiple coin change", {
  coins <- c(1, 5, 10, 25, 100)
  target <- 15
  expected <- c(5, 10)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("change with Lilliputian Coins", {
  coins <- c(1, 4, 15, 20, 50)
  target <- 23
  expected <- c(4, 4, 15)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("change with Lower Elbonia Coins", {
  coins <- c(1, 5, 10, 21, 25)
  target <- 63
  expected <- c(21, 21, 21)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("large target values", {
  coins <- c(1, 2, 5, 10, 20, 50, 100)
  target <- 999
  expected <- c(
    2,
    2,
    5,
    20,
    20,
    50,
    100,
    100,
    100,
    100,
    100,
    100,
    100,
    100,
    100
  )
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("possible change without unit coins available", {
  coins <- c(2, 5, 10, 20, 50)
  target <- 21
  expected <- c(2, 2, 2, 5, 10)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("another possible change without unit coins available", {
  coins <- c(4, 5)
  target <- 27
  expected <- c(4, 4, 4, 5, 5, 5)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("a greedy approach is not optimal", {
  coins <- c(1, 10, 11)
  target <- 20
  expected <- c(10, 10)
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("no coins make 0 change", {
  coins <- c(1, 5, 10, 21, 25)
  target <- 0
  expected <- c()
  expect_equal(find_fewest_coins(coins, target), expected)
})

test_that("error testing for change smaller than the smallest of coins", {
  coins <- c(5, 10)
  target <- 3
  expect_error(find_fewest_coins(coins, target))
})

test_that("error if no combination can add up to target", {
  coins <- c(5, 10)
  target <- 94
  expect_error(find_fewest_coins(coins, target))
})

test_that("cannot find negative change values", {
  coins <- c(1, 2, 5)
  target <- -5
  expect_error(find_fewest_coins(coins, target))
})
