# Exercism R Track

[![Build Status](https://github.com/exercism/r/workflows/Exercise%20tests/badge.svg)](https://github.com/exercism/r/actions/workflows/ci.yml)

Exercism problems in R

## Contributing Guide

- [Asking for help](#asking-for-help)
- [How to contribute](#how-to-contribute)
  * [Reporting or fixing bugs](#reporting-or-fixing-bugs)
  * [Reviewing issues and pull requests](#reviewing-issues-and-pull-requests)
  * [Porting exercises](#porting-exercises)
  * [Updating an exercise test suite](#updating-an-exercise-test-suite)
- [Repository structure and conventions](#repository-structure-and-conventions)
  * [Directory structure](#directory-structure)
  * [Exercise structure](#exercise-structure)
- [Writing an issue](#writing-an-issue)
- [Writing a pull request](#writing-a-pull-request)
- [Development Dependencies](#development-dependencies)
- [Example Solution](#example-solution)
- [Test Suite](#test-suite)
- [Running Tests](#running-tests)
- [R Style Guide](#style-guide)

### Asking for help
If stuck or in doubt just ask in the [Exercism forum][forum]! We try our best to be friendly and helpful, so don't be shy!

### How to contribute
As a first step we recommend you read the [contributing guide](https://exercism.org/docs/building).

#### Reporting or fixing bugs
Typical examples for a bug: A typo, a missing test case, an unclear or ambiguous problem description.
- If you are unsure whether you have really found a bug [just ask](#asking-for-help).
- To report a bug you can [write an issue](#writing-an-issue).
- If you have a fix you can [write a pull request](#writing-a-pull-request).

#### Reviewing issues and pull requests
If you have a dedicated opinion you are welcome to [write a comment](https://help.github.com/articles/commenting-on-a-pull-request/) for an [issue](https://github.com/exercism/r/issues) or a [pull request](https://github.com/exercism/r/pulls).
Please be detailed and include motivations or relevant links to support your opinion.

#### Porting exercises
See here for more information about [porting an exercise](https://exercism.org/docs/building/tracks/practice-exercises).
Of course you can also add a totally new exercise, but it might be a good idea to first discuss it in one of [our forums](#asking-for-help).

#### Updating an exercise test suite
Updating the test suite of an existing exercise is a special case because it usually affects all languages. See [Test suite](#test-suite) for how the tests are generated.
Note that the test suite must run within a couple of seconds.

### Repository structure and conventions
A general description of all the files and directories can be found [here](https://exercism.org/docs/building/tracks).

#### Directory structure
```
├── bin              scripts for testing, linting and generating tests
├── concepts         documents for each concept in the syllabus
├── config           macros shared by the test templates
├── docs             track documentation shown on the website
├── exercises
│   ├── concept
│   │   └── <exercise-name>
│   ├── practice
│   │   └── <exercise-name>
│   └── shared       documentation added to every exercise
├── reference        notes for contributors
└── config.json
```
- `config.json`: Note that every exercise has to be registered here, with a unique name. Practice exercises also need a difficulty, and are sorted by it: run `bin/reorder-exercises` after adding one.

#### Exercise structure
Each exercise has the following structure:
```
<exercise-name>
├── .docs
│   ├── instructions.md
│   └── instructions.append.md
├── .meta
│   ├── config.json
│   ├── example.R
│   ├── template.j2
│   └── tests.toml
├── <exercise-name>.R
└── test_<exercise-name>.R
```
- `<exercise-name>.R` usually contains an empty function declaration, as a starting point for the required solution.
- `test_<exercise-name>.R` is the [test suite](#test-suite).
- `.meta/example.R` is the source code of the sample solution. Concept exercises call this `.meta/exemplar.R`.
- `.meta/template.j2` and `.meta/tests.toml` are used to generate the test suite of most practice exercises.
- `.docs/instructions.md` comes from [problem-specifications](https://github.com/exercism/problem-specifications) for most practice exercises, so don't edit it here. Instructions specific to R go in the optional `.docs/instructions.append.md`.

Concept exercises need some other files, described in [How to implement an R concept exercise](reference/implementing-a-concept-exercise.md).

### Writing an issue
To report a bug you should [create an issue](https://help.github.com/articles/creating-an-issue/) [here](https://github.com/exercism/r/issues).

### Writing a pull request
To fix a bug you should [create a pull request from a fork](https://help.github.com/articles/creating-a-pull-request-from-a-fork/) from [here](https://github.com/exercism/r/pulls). See also [Exercism's pull request guide](https://exercism.org/docs/building/github/contributors-pull-request-guide).

### Development dependencies
You'll need to have a recent version of [R](https://cran.r-project.org/) installed on your system, as well as the `testthat` package (run `install.packages('testthat')` from the R console to install) in order to run tests.

Optionally, you may also want to install [pre-commit](https://pre-commit.com/) in order to make use of the suggested pre-commit hooks (these will assist with automated code style checks etc). See the [Style Guide](#style-guide) for more info.

### Example solution
The example solution doesn't have to be perfect, but should pass all of the tests and ideally also strive for a healthy balance of human readability and computational efficiency.

### Test suite
The test suite of a practice exercise should be derived from the respective `problem-specifications/exercises/<exercise-name>/canonical-data.json`.

If the exercise has a `.meta/template.j2` file, its test suite is generated, so don't edit `test_<exercise-name>.R` by hand. Instead, change the template, `.meta/tests.toml` (which selects the canonical test cases) or `.meta/additional-test-cases.json` (optional test cases specific to this track), then run:

```bash
bin/generate_tests.py <exercise-name>
```

This needs Python 3.10 or later and the packages in `requirements.txt` (run `pip install -r requirements.txt`). If an exercise has a `.meta/template.txt` file instead, it explains why the tests are written by hand.

### Running tests
To check that the example solution for a single exercise passes its tests, run this from the root of the repository:

```bash
bin/verify-exercises -e <exercise-name>
```

Leave out `-e <exercise-name>` to check all exercises. The script needs [`jq`](https://jqlang.org/), and works on a temporary copy, so none of the exercise files are changed.

The example solutions must pass the tests without failures. Additionally the tests should not run longer than a few seconds.

### Style guide
There are a variety of R style guides in circulation and opinions on the topic can vary widely which does make it hard to settle on specific standards. Our preference is to have R code in this repository follow the [tidyverse style guide](https://style.tidyverse.org/).

You are thus encouraged to run [`lintr`](https://github.com/r-lib/lintr) on your R scripts before opening a [pull request](#writing-a-pull-request) in order to check that your code adheres to this style guide before submitting it for review.

Note however that at the moment only the following linting rules are strictly enforced:

- line length should be no more than 150 characters
- objects should not be in camelCase, snake_case is preferred
- the assignment operator <- should be used
- all commas should be followed by a space (but not preceded by one)
- no absolute paths should be used
- infix operators (+, -, =, <-) should have spaces around them

To perform these specific checks locally, run `source("bin/run_lints.R")`.

We also recommend using [styler](https://github.com/r-lib/styler). You can have styler run automatically (when making code commits) by making use of a [pre-commit](https://pre-commit.com) hook.

Simply follow the installation instructions available [here](https://pre-commit.com/#install)
and then from the terminal run `pre-commit install` in your repo. The hooks defined in `.pre-commit-config.yaml` will then run automatically on any subsequent commits. This should help deal with most of the linting requirements.

You can run `pre-commit autoupdate` occasionally to update the hook revisions.

## R icon
The R logo was created by [Hadley Wickham](https://github.com/hadley) and others at [RStudio](https://www.rstudio.com/). The original file is licensed under version [4.0 of the Creative Commons Attribution-Share Alike license](https://creativecommons.org/licenses/by-sa/4.0/). We have adapted it, changing the colour scheme, for use on Exercism.

[forum]: https://forum.exercism.org/
