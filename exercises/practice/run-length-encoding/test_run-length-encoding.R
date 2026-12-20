# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/run-length-encoding/canonical-data.json
# File last updated on 2026-12-19

source("./run-length-encoding.R")
library(testthat)

# run-length encode a string

test_that("encode empty string", {
  expect_equal(encode(""), "")
})

test_that("encode single characters only are encoded without count", {
  expect_equal(encode("XYZ"), "XYZ")
})

test_that("encode string with no single characters", {
  expect_equal(encode("AABBBCCCC"), "2A3B4C")
})

test_that("encode single characters mixed with repeated characters", {
  expect_equal(
    encode("WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB"),
    "12WB12W3B24WB"
  )
})

test_that("encode multiple whitespace mixed in string", {
  expect_equal(encode("  hsqq qww  "), "2 hs2q q2w2 ")
})

test_that("encode lowercase characters", {
  expect_equal(encode("aabbbcccc"), "2a3b4c")
})

# run-length decode a string

test_that("decode empty string", {
  expect_equal(decode(""), "")
})

test_that("decode single characters only", {
  expect_equal(decode("XYZ"), "XYZ")
})

test_that("decode string with no single characters", {
  expect_equal(decode("2A3B4C"), "AABBBCCCC")
})

test_that("decode single characters with repeated characters", {
  expect_equal(
    decode("12WB12W3B24WB"),
    "WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB"
  )
})

test_that("decode multiple whitespace mixed in string", {
  expect_equal(decode("2 hs2q q2w2 "), "  hsqq qww  ")
})

test_that("decode lowercase string", {
  expect_equal(decode("2a3b4c"), "aabbbcccc")
})

# encode and then decode

test_that("encode followed by decode gives original string", {
  expect_equal("zzz ZZ  zZ" |> encode() |> decode(), "zzz ZZ  zZ")
})
