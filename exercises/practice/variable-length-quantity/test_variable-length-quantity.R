# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/variable-length-quantity/canonical-data.json
# File last updated on 2026-12-20

source("./variable-length-quantity.R")
library(testthat)

# Encode a series of integers, producing a series of bytes.

test_that("encode zero", {
  input <- c(0)
  expected <- c(0)
  expect_equal(encode(input), expected)
})

test_that("encode arbitrary single byte", {
  input <- c(64)
  expected <- c(64)
  expect_equal(encode(input), expected)
})

test_that("encode asymmetric single byte", {
  input <- c(83)
  expected <- c(83)
  expect_equal(encode(input), expected)
})

test_that("encode largest single byte", {
  input <- c(127)
  expected <- c(127)
  expect_equal(encode(input), expected)
})

test_that("encode smallest double byte", {
  input <- c(128)
  expected <- c(129, 0)
  expect_equal(encode(input), expected)
})

test_that("encode arbitrary double byte", {
  input <- c(8192)
  expected <- c(192, 0)
  expect_equal(encode(input), expected)
})

test_that("encode asymmetric double byte", {
  input <- c(173)
  expected <- c(129, 45)
  expect_equal(encode(input), expected)
})

test_that("encode largest double byte", {
  input <- c(16383)
  expected <- c(255, 127)
  expect_equal(encode(input), expected)
})

test_that("encode smallest triple byte", {
  input <- c(16384)
  expected <- c(129, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode arbitrary triple byte", {
  input <- c(1048576)
  expected <- c(192, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode asymmetric triple byte", {
  input <- c(120220)
  expected <- c(135, 171, 28)
  expect_equal(encode(input), expected)
})

test_that("encode largest triple byte", {
  input <- c(2097151)
  expected <- c(255, 255, 127)
  expect_equal(encode(input), expected)
})

test_that("encode smallest quadruple byte", {
  input <- c(2097152)
  expected <- c(129, 128, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode arbitrary quadruple byte", {
  input <- c(134217728)
  expected <- c(192, 128, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode asymmetric quadruple byte", {
  input <- c(3503876)
  expected <- c(129, 213, 238, 4)
  expect_equal(encode(input), expected)
})

test_that("encode largest quadruple byte", {
  input <- c(268435455)
  expected <- c(255, 255, 255, 127)
  expect_equal(encode(input), expected)
})

test_that("encode smallest quintuple byte", {
  input <- c(268435456)
  expected <- c(129, 128, 128, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode arbitrary quintuple byte", {
  input <- c(4278190080)
  expected <- c(143, 248, 128, 128, 0)
  expect_equal(encode(input), expected)
})

test_that("encode asymmetric quintuple byte", {
  input <- c(2254790917)
  expected <- c(136, 179, 149, 194, 5)
  expect_equal(encode(input), expected)
})

test_that("encode maximum 32-bit integer input", {
  input <- c(4294967295)
  expected <- c(143, 255, 255, 255, 127)
  expect_equal(encode(input), expected)
})

test_that("encode two single-byte values", {
  input <- c(64, 127)
  expected <- c(64, 127)
  expect_equal(encode(input), expected)
})

test_that("encode two multi-byte values", {
  input <- c(16384, 1193046)
  expected <- c(129, 128, 0, 200, 232, 86)
  expect_equal(encode(input), expected)
})

test_that("encode many multi-byte values", {
  input <- c(8192, 1193046, 268435455, 0, 16383, 16384)
  # fmt: skip
  expected <- c(
    192, 0, 200, 232, 86, 255, 255, 255, 127, 0,
    255, 127, 129, 128, 0
  )
  expect_equal(encode(input), expected)
})

# Decode a series of bytes, producing a series of integers.

test_that("decode one byte", {
  input <- c(127)
  expected <- c(127)
  expect_equal(decode(input), expected)
})

test_that("decode two bytes", {
  input <- c(192, 0)
  expected <- c(8192)
  expect_equal(decode(input), expected)
})

test_that("decode three bytes", {
  input <- c(255, 255, 127)
  expected <- c(2097151)
  expect_equal(decode(input), expected)
})

test_that("decode four bytes", {
  input <- c(129, 128, 128, 0)
  expected <- c(2097152)
  expect_equal(decode(input), expected)
})

test_that("decode maximum 32-bit integer", {
  input <- c(143, 255, 255, 255, 127)
  expected <- c(4294967295)
  expect_equal(decode(input), expected)
})

test_that("decode incomplete sequence causes error", {
  input <- c(255)
  expect_error(decode(input))
})

test_that("decode incomplete sequence causes error, even if value is zero", {
  input <- c(128)
  expect_error(decode(input))
})

test_that("decode multiple values", {
  # fmt: skip
  input <- c(
    192, 0, 200, 232, 86, 255, 255, 255, 127, 0,
    255, 127, 129, 128, 0
  )
  expected <- c(8192, 1193046, 268435455, 0, 16383, 16384)
  expect_equal(decode(input), expected)
})
