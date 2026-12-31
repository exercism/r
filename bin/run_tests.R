# Test the example/exemplar solutions of all concept and practice exercises

test_exercise <- function(exercise, type, solution) {
  message("Testing ", type, " exercise: ", exercise)
  exercise_dir <- file.path("..", "exercises", type, exercise)
  solution_file <- paste0(exercise, ".R")
  test_file <- paste0("test_", exercise, ".R")

  file.copy(file.path(exercise_dir, ".meta", solution), solution_file)
  file.copy(file.path(exercise_dir, test_file), test_file)

  # solutions are sourced into the global environment, so remove whatever they
  # define there before testing the next exercise
  globals <- ls(globalenv())
  source(test_file)
  rm(list = setdiff(ls(globalenv()), globals), envir = globalenv())
}

run_tests <- function() {

  # create temp directory for testing purposes
  temp_dir <- "temp"
  dir.create(temp_dir)
  setwd(temp_dir)

  on.exit({
    # clean up on exit
    setwd(dir = "../")
    unlink("temp", recursive = TRUE)
  })

  # read config and test all exercises
  config <- jsonlite::fromJSON(file.path("..", "config.json"))
  lapply(
    config$exercises$concept$slug,
    test_exercise,
    type = "concept",
    solution = "exemplar.R"
  )
  lapply(
    config$exercises$practice$slug,
    test_exercise,
    type = "practice",
    solution = "example.R"
  )
}

run_tests()
