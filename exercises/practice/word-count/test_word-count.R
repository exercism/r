# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/word-count/canonical-data.json
# File last updated on 2026-12-20

source("./word-count.R")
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

test_that("count one word", {
  sentence <- "word"
  expected <- list(
    "word" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("count one of each word", {
  sentence <- "one of each"
  expected <- list(
    "one" = 1,
    "of" = 1,
    "each" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("multiple occurrences of a word", {
  sentence <- "one fish two fish red fish blue fish"
  expected <- list(
    "one" = 1,
    "fish" = 4,
    "two" = 1,
    "red" = 1,
    "blue" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("handles cramped lists", {
  sentence <- "one,two,three"
  expected <- list(
    "one" = 1,
    "two" = 1,
    "three" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("handles expanded lists", {
  sentence <- "one,\ntwo,\nthree"
  expected <- list(
    "one" = 1,
    "two" = 1,
    "three" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("ignore punctuation", {
  sentence <- "car: carpet as java: javascript!!&@$%^&"
  expected <- list(
    "car" = 1,
    "carpet" = 1,
    "as" = 1,
    "java" = 1,
    "javascript" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("include numbers", {
  sentence <- "testing, 1, 2 testing"
  expected <- list(
    "testing" = 2,
    "1" = 1,
    "2" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("normalize case", {
  sentence <- "go Go GO Stop stop"
  expected <- list(
    "go" = 3,
    "stop" = 2
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("with apostrophes", {
  sentence <- "'First: don't laugh. Then: don't cry. You're getting it.'"
  expected <- list(
    "first" = 1,
    "don't" = 2,
    "laugh" = 1,
    "then" = 1,
    "cry" = 1,
    "you're" = 1,
    "getting" = 1,
    "it" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("with quotations", {
  sentence <- "Joe can't tell between 'large' and large."
  expected <- list(
    "joe" = 1,
    "can't" = 1,
    "tell" = 1,
    "between" = 1,
    "large" = 2,
    "and" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("substrings from the beginning", {
  sentence <- "Joe can't tell between app, apple and a."
  expected <- list(
    "joe" = 1,
    "can't" = 1,
    "tell" = 1,
    "between" = 1,
    "app" = 1,
    "apple" = 1,
    "and" = 1,
    "a" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("multiple spaces not detected as a word", {
  sentence <- " multiple   whitespaces"
  expected <- list(
    "multiple" = 1,
    "whitespaces" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("alternating word separators not detected as a word", {
  sentence <- ",\n,one,\n ,two \n 'three'"
  expected <- list(
    "one" = 1,
    "two" = 1,
    "three" = 1
  )
  expect_equal_pairs(word_count(sentence), expected)
})

test_that("quotation for word with apostrophe", {
  sentence <- "can, can't, 'can't'"
  expected <- list(
    "can" = 1,
    "can't" = 2
  )
  expect_equal_pairs(word_count(sentence), expected)
})
