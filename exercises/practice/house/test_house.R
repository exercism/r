# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/house/canonical-data.json
# File last updated on 2026-12-19

source("./house.R")
library(testthat)

test_that("verse one - the house that jack built", {
  expected <- c(
    "This is the house that Jack built."
  )
  expect_equal(recite(1, 1), expected)
})

test_that("verse two - the malt that lay", {
  expected <- c(
    "This is the malt that lay in the house that Jack built."
  )
  expect_equal(recite(2, 2), expected)
})

test_that("verse three - the rat that ate", {
  expected <- c(
    "This is the rat that ate the malt that lay in the house that Jack built."
  )
  expect_equal(recite(3, 3), expected)
})

test_that("verse four - the cat that killed", {
  expected <- c(
    "This is the cat that killed the rat that ate the malt that lay in the house that Jack built."
  )
  expect_equal(recite(4, 4), expected)
})

test_that("verse five - the dog that worried", {
  expected <- c(
    "This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built."
  )
  expect_equal(recite(5, 5), expected)
})

test_that("verse six - the cow with the crumpled horn", {
  expected <- c(
    "This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(6, 6), expected)
})

test_that("verse seven - the maiden all forlorn", {
  expected <- c(
    "This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(7, 7), expected)
})

test_that("verse eight - the man all tattered and torn", {
  expected <- c(
    "This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(8, 8), expected)
})

test_that("verse nine - the priest all shaven and shorn", {
  expected <- c(
    "This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(9, 9), expected)
})

test_that("verse 10 - the rooster that crowed in the morn", {
  expected <- c(
    "This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(10, 10), expected)
})

test_that("verse 11 - the farmer sowing his corn", {
  expected <- c(
    "This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(11, 11), expected)
})

test_that("verse 12 - the horse and the hound and the horn", {
  expected <- c(
    "This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(12, 12), expected)
})

test_that("multiple verses", {
  expected <- c(
    "This is the cat that killed the rat that ate the malt that lay in the house that Jack built.",
    "This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.",
    "This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(4, 8), expected)
})

test_that("full rhyme", {
  expected <- c(
    "This is the house that Jack built.",
    "This is the malt that lay in the house that Jack built.",
    "This is the rat that ate the malt that lay in the house that Jack built.",
    "This is the cat that killed the rat that ate the malt that lay in the house that Jack built.",
    "This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.",
    "This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.", # nolint
    "This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built." # nolint
  )
  expect_equal(recite(1, 12), expected)
})
