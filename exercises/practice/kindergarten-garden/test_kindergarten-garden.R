# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/kindergarten-garden/canonical-data.json
# File last updated on 2026-12-20

source("./kindergarten-garden.R")
library(testthat)

# partial garden

test_that("garden with single student", {
  garden <- "RC\nGG"
  child <- "Alice"
  expected <- c("Radish", "Clover", "Grass", "Grass")
  expect_equal(plants(garden, child), expected)
})

test_that("different garden with single student", {
  garden <- "VC\nRC"
  child <- "Alice"
  expected <- c("Violet", "Clover", "Radish", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("garden with two students", {
  garden <- "VVCG\nVVRC"
  child <- "Bob"
  expected <- c("Clover", "Grass", "Radish", "Clover")
  expect_equal(plants(garden, child), expected)
})

# multiple students for the same garden with three students

test_that("second student's garden", {
  garden <- "VVCCGG\nVVCCGG"
  child <- "Bob"
  expected <- c("Clover", "Clover", "Clover", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("third student's garden", {
  garden <- "VVCCGG\nVVCCGG"
  child <- "Charlie"
  expected <- c("Grass", "Grass", "Grass", "Grass")
  expect_equal(plants(garden, child), expected)
})

# full garden

test_that("for Alice, first student's garden", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Alice"
  expected <- c("Violet", "Radish", "Violet", "Radish")
  expect_equal(plants(garden, child), expected)
})

test_that("for Bob, second student's garden", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Bob"
  expected <- c("Clover", "Grass", "Clover", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("for Charlie", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Charlie"
  expected <- c("Violet", "Violet", "Clover", "Grass")
  expect_equal(plants(garden, child), expected)
})

test_that("for David", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "David"
  expected <- c("Radish", "Violet", "Clover", "Radish")
  expect_equal(plants(garden, child), expected)
})

test_that("for Eve", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Eve"
  expected <- c("Clover", "Grass", "Radish", "Grass")
  expect_equal(plants(garden, child), expected)
})

test_that("for Fred", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Fred"
  expected <- c("Grass", "Clover", "Violet", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("for Ginny", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Ginny"
  expected <- c("Clover", "Grass", "Grass", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("for Harriet", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Harriet"
  expected <- c("Violet", "Radish", "Radish", "Violet")
  expect_equal(plants(garden, child), expected)
})

test_that("for Ileana", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Ileana"
  expected <- c("Grass", "Clover", "Violet", "Clover")
  expect_equal(plants(garden, child), expected)
})

test_that("for Joseph", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Joseph"
  expected <- c("Violet", "Clover", "Violet", "Grass")
  expect_equal(plants(garden, child), expected)
})

test_that("for Kincaid, second to last student's garden", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Kincaid"
  expected <- c("Grass", "Clover", "Clover", "Grass")
  expect_equal(plants(garden, child), expected)
})

test_that("for Larry, last student's garden", {
  garden <- "VRCGVVRVCGGCCGVRGCVCGCGV\nVRCCCGCRRGVCGCRVVCVGCGCV"
  child <- "Larry"
  expected <- c("Grass", "Violet", "Clover", "Violet")
  expect_equal(plants(garden, child), expected)
})
