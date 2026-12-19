# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/sublist/canonical-data.json
# File last updated on 2026-12-19

source("./sublist.R")
library(testthat)

test_that("empty lists", {
  vector_one <- c()
  vector_two <- c()
  expect_equal(compare(vector_one, vector_two), "equal")
})

test_that("empty list within non empty list", {
  vector_one <- c()
  vector_two <- c(1, 2, 3)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("non empty list contains empty list", {
  vector_one <- c(1, 2, 3)
  vector_two <- c()
  expect_equal(compare(vector_one, vector_two), "supervector")
})

test_that("list equals itself", {
  vector_one <- c(1, 2, 3)
  vector_two <- c(1, 2, 3)
  expect_equal(compare(vector_one, vector_two), "equal")
})

test_that("different lists", {
  vector_one <- c(1, 2, 3)
  vector_two <- c(2, 3, 4)
  expect_equal(compare(vector_one, vector_two), "unequal")
})

test_that("false start", {
  vector_one <- c(1, 2, 5)
  vector_two <- c(0, 1, 2, 3, 1, 2, 5, 6)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("consecutive", {
  vector_one <- c(1, 1, 2)
  vector_two <- c(0, 1, 1, 1, 2, 1, 2)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("sublist at start", {
  vector_one <- c(0, 1, 2)
  vector_two <- c(0, 1, 2, 3, 4, 5)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("sublist in middle", {
  vector_one <- c(2, 3, 4)
  vector_two <- c(0, 1, 2, 3, 4, 5)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("sublist at end", {
  vector_one <- c(3, 4, 5)
  vector_two <- c(0, 1, 2, 3, 4, 5)
  expect_equal(compare(vector_one, vector_two), "subvector")
})

test_that("at start of superlist", {
  vector_one <- c(0, 1, 2, 3, 4, 5)
  vector_two <- c(0, 1, 2)
  expect_equal(compare(vector_one, vector_two), "supervector")
})

test_that("in middle of superlist", {
  vector_one <- c(0, 1, 2, 3, 4, 5)
  vector_two <- c(2, 3)
  expect_equal(compare(vector_one, vector_two), "supervector")
})

test_that("at end of superlist", {
  vector_one <- c(0, 1, 2, 3, 4, 5)
  vector_two <- c(3, 4, 5)
  expect_equal(compare(vector_one, vector_two), "supervector")
})

test_that("first list missing element from second list", {
  vector_one <- c(1, 3)
  vector_two <- c(1, 2, 3)
  expect_equal(compare(vector_one, vector_two), "unequal")
})

test_that("second list missing element from first list", {
  vector_one <- c(1, 2, 3)
  vector_two <- c(1, 3)
  expect_equal(compare(vector_one, vector_two), "unequal")
})

test_that("first list missing additional digits from second list", {
  vector_one <- c(1, 2)
  vector_two <- c(1, 22)
  expect_equal(compare(vector_one, vector_two), "unequal")
})

test_that("order matters to a list", {
  vector_one <- c(1, 2, 3)
  vector_two <- c(3, 2, 1)
  expect_equal(compare(vector_one, vector_two), "unequal")
})

test_that("same digits but different numbers", {
  vector_one <- c(1, 0, 1)
  vector_two <- c(10, 1)
  expect_equal(compare(vector_one, vector_two), "unequal")
})
