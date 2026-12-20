# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/nucleotide-count/canonical-data.json
# File last updated on 2026-12-19

source("./nucleotide-count.R")
library(testthat)

# When comparing lists, all.equal expects the objects to be in the same order
# This expectation instead checks that a) the set of names are the same and
# b) each named object is equal
expect_equal_pairs <- function(object, expected) {
  expect_equal(
    sort(names(object)),
    sort(names(expected)),
    info = "names in lists differ"
  )
  for (name in names(expected)) {
    expect_equal(object[name], expected[name], info = "list element missing")
  }
}

test_that("empty strand", {
  strand <- ""
  expected <- list(
    A = 0,
    C = 0,
    G = 0,
    T = 0
  )
  expect_equal_pairs(nucleotide_count(strand), expected)
})

test_that("can count one nucleotide in single-character input", {
  strand <- "G"
  expected <- list(
    A = 0,
    C = 0,
    G = 1,
    T = 0
  )
  expect_equal_pairs(nucleotide_count(strand), expected)
})

test_that("strand with repeated nucleotide", {
  strand <- "GGGGGGG"
  expected <- list(
    A = 0,
    C = 0,
    G = 7,
    T = 0
  )
  expect_equal_pairs(nucleotide_count(strand), expected)
})

test_that("strand with multiple nucleotides", {
  strand <- "AGCTTTTCATTCTGACTGCAACGGGCAATATGTCTCTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC"
  expected <- list(
    A = 20,
    C = 12,
    G = 17,
    T = 21
  )
  expect_equal_pairs(nucleotide_count(strand), expected)
})

test_that("strand with invalid nucleotides", {
  strand <- "AGXXACT"
  expect_error(nucleotide_count(strand))
})
