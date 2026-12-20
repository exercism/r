# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/tree/main/exercises/tournament/canonical-data.json
# File last updated on 2026-12-20

source("./tournament.R")
library(testthat)

test_that("just the header if no input", {
  input <- character(0)
  expect_equal(
    tournament(input),
    data.frame(
      Team = character(0),
      MP = numeric(0),
      W = numeric(0),
      D = numeric(0),
      L = numeric(0),
      P = numeric(0)
    )
  )
})

test_that("a win is three points, a loss is zero points", {
  input <- c("Allegoric Alaskans;Blithering Badgers;win")
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers"
      ),
      MP = c(1, 1),
      W = c(1, 0),
      D = c(0, 0),
      L = c(0, 1),
      P = c(3, 0)
    )
  )
})

test_that("a win can also be expressed as a loss", {
  input <- c("Blithering Badgers;Allegoric Alaskans;loss")
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers"
      ),
      MP = c(1, 1),
      W = c(1, 0),
      D = c(0, 0),
      L = c(0, 1),
      P = c(3, 0)
    )
  )
})

test_that("a different team can win", {
  input <- c("Blithering Badgers;Allegoric Alaskans;win")
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Blithering Badgers",
        "Allegoric Alaskans"
      ),
      MP = c(1, 1),
      W = c(1, 0),
      D = c(0, 0),
      L = c(0, 1),
      P = c(3, 0)
    )
  )
})

test_that("a draw is one point each", {
  input <- c("Allegoric Alaskans;Blithering Badgers;draw")
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers"
      ),
      MP = c(1, 1),
      W = c(0, 0),
      D = c(1, 1),
      L = c(0, 0),
      P = c(1, 1)
    )
  )
})

test_that("There can be more than one match", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;win",
    "Allegoric Alaskans;Blithering Badgers;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers"
      ),
      MP = c(2, 2),
      W = c(2, 0),
      D = c(0, 0),
      L = c(0, 2),
      P = c(6, 0)
    )
  )
})

test_that("There can be more than one winner", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Allegoric Alaskans;Blithering Badgers;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers"
      ),
      MP = c(2, 2),
      W = c(1, 1),
      D = c(0, 0),
      L = c(1, 1),
      P = c(3, 3)
    )
  )
})

test_that("There can be more than two teams", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;win",
    "Blithering Badgers;Courageous Californians;win",
    "Courageous Californians;Allegoric Alaskans;loss"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians"
      ),
      MP = c(2, 2, 2),
      W = c(2, 1, 0),
      D = c(0, 0, 0),
      L = c(0, 1, 2),
      P = c(6, 3, 0)
    )
  )
})

test_that("typical input", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;win",
    "Devastating Donkeys;Courageous Californians;draw",
    "Devastating Donkeys;Allegoric Alaskans;win",
    "Courageous Californians;Blithering Badgers;loss",
    "Blithering Badgers;Devastating Donkeys;loss",
    "Allegoric Alaskans;Courageous Californians;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Devastating Donkeys",
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians"
      ),
      MP = c(3, 3, 3, 3),
      W = c(2, 2, 1, 0),
      D = c(1, 0, 0, 1),
      L = c(0, 1, 2, 2),
      P = c(7, 6, 3, 1)
    )
  )
})

test_that("incomplete competition (not all pairs have played)", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "Courageous Californians;Blithering Badgers;draw",
    "Allegoric Alaskans;Courageous Californians;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians",
        "Devastating Donkeys"
      ),
      MP = c(3, 2, 2, 1),
      W = c(2, 1, 0, 0),
      D = c(0, 1, 1, 0),
      L = c(1, 0, 1, 1),
      P = c(6, 4, 1, 0)
    )
  )
})

test_that("ties broken alphabetically", {
  input <- c(
    "Courageous Californians;Devastating Donkeys;win",
    "Allegoric Alaskans;Blithering Badgers;win",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "Courageous Californians;Blithering Badgers;win",
    "Blithering Badgers;Devastating Donkeys;draw",
    "Allegoric Alaskans;Courageous Californians;draw"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Courageous Californians",
        "Blithering Badgers",
        "Devastating Donkeys"
      ),
      MP = c(3, 3, 3, 3),
      W = c(2, 2, 0, 0),
      D = c(1, 1, 1, 1),
      L = c(0, 0, 2, 2),
      P = c(7, 7, 1, 1)
    )
  )
})

test_that("ensure points sorted numerically", {
  input <- c(
    "Devastating Donkeys;Blithering Badgers;win",
    "Devastating Donkeys;Blithering Badgers;win",
    "Devastating Donkeys;Blithering Badgers;win",
    "Devastating Donkeys;Blithering Badgers;win",
    "Blithering Badgers;Devastating Donkeys;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Devastating Donkeys",
        "Blithering Badgers"
      ),
      MP = c(5, 5),
      W = c(4, 1),
      D = c(0, 0),
      L = c(1, 4),
      P = c(12, 3)
    )
  )
})

# Additional tests for this track

test_that("an empty line", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "",
    "Courageous Californians;Blithering Badgers;draw",
    "Allegoric Alaskans;Courageous Californians;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians",
        "Devastating Donkeys"
      ),
      MP = c(3, 2, 2, 1),
      W = c(2, 1, 0, 0),
      D = c(0, 1, 1, 0),
      L = c(1, 0, 1, 1),
      P = c(6, 4, 1, 0)
    )
  )
})

test_that("wrong separator used", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "Courageous Californians;Blithering Badgers;draw",
    "Devastating Donkeys@Courageous Californians;draw",
    "Allegoric Alaskans;Courageous Californians;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians",
        "Devastating Donkeys"
      ),
      MP = c(3, 2, 2, 1),
      W = c(2, 1, 0, 0),
      D = c(0, 1, 1, 0),
      L = c(1, 0, 1, 1),
      P = c(6, 4, 1, 0)
    )
  )
})

test_that("too many separators", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Devastating Donkeys;Courageous Californians;draw;5",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "Courageous Californians;Blithering Badgers;draw",
    "Allegoric Alaskans;Courageous Californians;win"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians",
        "Devastating Donkeys"
      ),
      MP = c(3, 2, 2, 1),
      W = c(2, 1, 0, 0),
      D = c(0, 1, 1, 0),
      L = c(1, 0, 1, 1),
      P = c(6, 4, 1, 0)
    )
  )
})

test_that("invalid match result", {
  input <- c(
    "Allegoric Alaskans;Blithering Badgers;loss",
    "Devastating Donkeys;Allegoric Alaskans;loss",
    "Courageous Californians;Blithering Badgers;draw",
    "Allegoric Alaskans;Courageous Californians;win",
    "Devastating Donkeys;Allegoric Alaskans;dra"
  )
  expect_equal(
    tournament(input),
    data.frame(
      Team = c(
        "Allegoric Alaskans",
        "Blithering Badgers",
        "Courageous Californians",
        "Devastating Donkeys"
      ),
      MP = c(3, 2, 2, 1),
      W = c(2, 1, 0, 0),
      D = c(0, 1, 1, 0),
      L = c(1, 0, 1, 1),
      P = c(6, 4, 1, 0)
    )
  )
})
