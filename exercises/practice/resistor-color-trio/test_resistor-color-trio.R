# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/resistor-color-trio/canonical-data.json
# File last updated on 2026-12-19

source("./resistor-color-trio.R")
library(testthat)

test_that("Orange and orange and black", {
  colors <- c("orange", "orange", "black")
  expect_equal(label(colors), "33 ohms")
})

test_that("Blue and grey and brown", {
  colors <- c("blue", "grey", "brown")
  expect_equal(label(colors), "680 ohms")
})

test_that("Red and black and red", {
  colors <- c("red", "black", "red")
  expect_equal(label(colors), "2 kiloohms")
})

test_that("Green and brown and orange", {
  colors <- c("green", "brown", "orange")
  expect_equal(label(colors), "51 kiloohms")
})

test_that("Yellow and violet and yellow", {
  colors <- c("yellow", "violet", "yellow")
  expect_equal(label(colors), "470 kiloohms")
})

test_that("Blue and violet and blue", {
  colors <- c("blue", "violet", "blue")
  expect_equal(label(colors), "67 megaohms")
})

test_that("Minimum possible value", {
  colors <- c("black", "black", "black")
  expect_equal(label(colors), "0 ohms")
})

test_that("Maximum possible value", {
  colors <- c("white", "white", "white")
  expect_equal(label(colors), "99 gigaohms")
})

test_that("First two colors make an invalid octal number", {
  colors <- c("black", "grey", "black")
  expect_equal(label(colors), "8 ohms")
})

test_that("Ignore extra colors", {
  colors <- c("blue", "green", "yellow", "orange")
  expect_equal(label(colors), "650 kiloohms")
})
