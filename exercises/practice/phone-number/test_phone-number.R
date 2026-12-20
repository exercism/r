# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/phone-number/canonical-data.json
# File last updated on 2026-12-19

source("./phone-number.R")
library(testthat)

test_that("cleans the number", {
  phrase <- "(223) 456-7890"
  expect_equal(parse_phone_number(phrase), "2234567890")
})

test_that("cleans numbers with dots", {
  phrase <- "223.456.7890"
  expect_equal(parse_phone_number(phrase), "2234567890")
})

test_that("cleans numbers with multiple spaces", {
  phrase <- "223 456   7890   "
  expect_equal(parse_phone_number(phrase), "2234567890")
})

test_that("invalid when 9 digits", {
  phrase <- "123456789"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid when 11 digits does not start with a 1", {
  phrase <- "22234567890"
  expect_null(parse_phone_number(phrase))
})

test_that("valid when 11 digits and starting with 1", {
  phrase <- "12234567890"
  expect_equal(parse_phone_number(phrase), "2234567890")
})

test_that("valid when 11 digits and starting with 1 even with punctuation", {
  phrase <- "+1 (223) 456-7890"
  expect_equal(parse_phone_number(phrase), "2234567890")
})

test_that("invalid when more than 11 digits", {
  phrase <- "321234567890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid with letters", {
  phrase <- "523-abc-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid with punctuations", {
  phrase <- "523-@:!-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if area code starts with 0", {
  phrase <- "(023) 456-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if area code starts with 1", {
  phrase <- "(123) 456-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if exchange code starts with 0", {
  phrase <- "(223) 056-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if exchange code starts with 1", {
  phrase <- "(223) 156-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if area code starts with 0 on valid 11-digit number", {
  phrase <- "1 (023) 456-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if area code starts with 1 on valid 11-digit number", {
  phrase <- "1 (123) 456-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if exchange code starts with 0 on valid 11-digit number", {
  phrase <- "1 (223) 056-7890"
  expect_null(parse_phone_number(phrase))
})

test_that("invalid if exchange code starts with 1 on valid 11-digit number", {
  phrase <- "1 (223) 156-7890"
  expect_null(parse_phone_number(phrase))
})
