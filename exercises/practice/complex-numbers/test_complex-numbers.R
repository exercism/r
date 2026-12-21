# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/complex-numbers/canonical-data.json
# File last updated on 2026-12-20

source("./complex-numbers.R")
library(testthat)

# Real part

test_that("Real part of a purely real number", {
  z <- create(1, 0)
  expect_equal(real(z), 1)
})

test_that("Real part of a purely imaginary number", {
  z <- create(0, 1)
  expect_equal(real(z), 0)
})

test_that("Real part of a number with real and imaginary part", {
  z <- create(1, 2)
  expect_equal(real(z), 1)
})

# Imaginary part

test_that("Imaginary part of a purely real number", {
  z <- create(1, 0)
  expect_equal(imag(z), 0)
})

test_that("Imaginary part of a purely imaginary number", {
  z <- create(0, 1)
  expect_equal(imag(z), 1)
})

test_that("Imaginary part of a number with real and imaginary part", {
  z <- create(1, 2)
  expect_equal(imag(z), 2)
})

test_that("Imaginary unit", {
  z1 <- create(0, 1)
  z2 <- create(0, 1)
  expect_equal(multiply(z1, z2), create(-1, 0), tolerance = 1e-4)
})

# Arithmetic

# Addition

test_that("Add purely real numbers", {
  z1 <- create(1, 0)
  z2 <- create(2, 0)
  expect_equal(add(z1, z2), create(3, 0))
})

test_that("Add purely imaginary numbers", {
  z1 <- create(0, 1)
  z2 <- create(0, 2)
  expect_equal(add(z1, z2), create(0, 3))
})

test_that("Add numbers with real and imaginary part", {
  z1 <- create(1, 2)
  z2 <- create(3, 4)
  expect_equal(add(z1, z2), create(4, 6))
})

# Subtraction

test_that("Subtract purely real numbers", {
  z1 <- create(1, 0)
  z2 <- create(2, 0)
  expect_equal(subtract(z1, z2), create(-1, 0))
})

test_that("Subtract purely imaginary numbers", {
  z1 <- create(0, 1)
  z2 <- create(0, 2)
  expect_equal(subtract(z1, z2), create(0, -1))
})

test_that("Subtract numbers with real and imaginary part", {
  z1 <- create(1, 2)
  z2 <- create(3, 4)
  expect_equal(subtract(z1, z2), create(-2, -2))
})

# Multiplication

test_that("Multiply purely real numbers", {
  z1 <- create(1, 0)
  z2 <- create(2, 0)
  expect_equal(multiply(z1, z2), create(2, 0), tolerance = 1e-4)
})

test_that("Multiply purely imaginary numbers", {
  z1 <- create(0, 1)
  z2 <- create(0, 2)
  expect_equal(multiply(z1, z2), create(-2, 0), tolerance = 1e-4)
})

test_that("Multiply numbers with real and imaginary part", {
  z1 <- create(1, 2)
  z2 <- create(3, 4)
  expect_equal(multiply(z1, z2), create(-5, 10), tolerance = 1e-4)
})

# Division

test_that("Divide purely real numbers", {
  z1 <- create(1, 0)
  z2 <- create(2, 0)
  expect_equal(divide(z1, z2), create(0.5, 0), tolerance = 1e-4)
})

test_that("Divide purely imaginary numbers", {
  z1 <- create(0, 1)
  z2 <- create(0, 2)
  expect_equal(divide(z1, z2), create(0.5, 0), tolerance = 1e-4)
})

test_that("Divide numbers with real and imaginary part", {
  z1 <- create(1, 2)
  z2 <- create(3, 4)
  expect_equal(divide(z1, z2), create(0.44, 0.08), tolerance = 1e-4)
})

# Absolute value

test_that("Absolute value of a positive purely real number", {
  z <- create(5, 0)
  expect_equal(absolute(z), 5, tolerance = 1e-4)
})

test_that("Absolute value of a negative purely real number", {
  z <- create(-5, 0)
  expect_equal(absolute(z), 5, tolerance = 1e-4)
})

test_that("Absolute value of a purely imaginary number with positive imaginary part", {
  z <- create(0, 5)
  expect_equal(absolute(z), 5, tolerance = 1e-4)
})

test_that("Absolute value of a purely imaginary number with negative imaginary part", {
  z <- create(0, -5)
  expect_equal(absolute(z), 5, tolerance = 1e-4)
})

test_that("Absolute value of a number with real and imaginary part", {
  z <- create(3, 4)
  expect_equal(absolute(z), 5, tolerance = 1e-4)
})

# Complex conjugate

test_that("Conjugate a purely real number", {
  z <- create(5, 0)
  expect_equal(conjugate(z), create(5, 0))
})

test_that("Conjugate a purely imaginary number", {
  z <- create(0, 5)
  expect_equal(conjugate(z), create(0, -5))
})

test_that("Conjugate a number with real and imaginary part", {
  z <- create(1, 1)
  expect_equal(conjugate(z), create(1, -1))
})

# Complex exponential function

test_that("Euler's identity/formula", {
  z <- create(0, pi)
  expect_equal(exponential(z), create(-1, 0), tolerance = 1e-4)
})

test_that("Exponential of 0", {
  z <- create(0, 0)
  expect_equal(exponential(z), create(1, 0), tolerance = 1e-4)
})

test_that("Exponential of a purely real number", {
  z <- create(1, 0)
  expect_equal(exponential(z), create(exp(1), 0), tolerance = 1e-4)
})

test_that("Exponential of a number with real and imaginary part", {
  z <- create(log(2), pi)
  expect_equal(exponential(z), create(-2, 0), tolerance = 1e-4)
})

test_that("Exponential resulting in a number with real and imaginary part", {
  z <- create(log(2) / 2, pi / 4)
  expect_equal(exponential(z), create(1, 1), tolerance = 1e-4)
})

# Operations between real numbers and complex numbers

test_that("Add real number to complex number", {
  z1 <- create(1, 2)
  z2 <- 5
  expect_equal(add(z1, z2), create(6, 2))
})

test_that("Add complex number to real number", {
  z1 <- 5
  z2 <- create(1, 2)
  expect_equal(add(z1, z2), create(6, 2))
})

test_that("Subtract real number from complex number", {
  z1 <- create(5, 7)
  z2 <- 4
  expect_equal(subtract(z1, z2), create(1, 7))
})

test_that("Subtract complex number from real number", {
  z1 <- 4
  z2 <- create(5, 7)
  expect_equal(subtract(z1, z2), create(-1, -7))
})

test_that("Multiply complex number by real number", {
  z1 <- create(2, 5)
  z2 <- 5
  expect_equal(multiply(z1, z2), create(10, 25), tolerance = 1e-4)
})

test_that("Multiply real number by complex number", {
  z1 <- 5
  z2 <- create(2, 5)
  expect_equal(multiply(z1, z2), create(10, 25), tolerance = 1e-4)
})

test_that("Divide complex number by real number", {
  z1 <- create(10, 100)
  z2 <- 10
  expect_equal(divide(z1, z2), create(1, 10), tolerance = 1e-4)
})

test_that("Divide real number by complex number", {
  z1 <- 5
  z2 <- create(1, 1)
  expect_equal(divide(z1, z2), create(2.5, -2.5), tolerance = 1e-4)
})
