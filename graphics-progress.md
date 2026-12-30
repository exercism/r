# Accessible plots for concept documents: progress

This follows the discussion in #490 and in the forum thread [Graphics in teaching materials?](https://exercism.org/forum/t/graphics-in-teaching-materials/110189)

There is now a cleaned-up example histogram, and a Claude skill that applies the same formatting to other ggplot2 code. No plots have been added to student-facing documents yet.

## The example

The plot shows 10,000 values from `rnorm()` for each of three standard deviations. It is a single SVG file that the website inverts in dark mode.

<!-- Drag concepts/randomness/.graphics/normal_histograms-invertible.svg here when pasting into GitHub -->

Changes from the version in #490:

| Before | Now |
| :-- | :-- |
| Separate light and dark files | One `-invertible.svg` file |
| Jagged line from very narrow bins | Solid bars with bins five times wider |
| Heavy label bars, almost invisible in dark mode | Plain bold labels above each panel |
| Different random data on every run | Fixed seed |
| No alt text | Alt text, plus a description for the document |

Proposed text for `randomness/about.md`:

> Increasing `sd` makes the bell shape lower and wider, while the center stays at the mean.
>
> ![Three histograms of 10,000 random values from rnorm(), all centered on 0. As sd increases from 0.5 to 1 to 2, the bell shape becomes lower and wider. Described in the text below.](https://assets.exercism.org/images/tracks/r/randomness/normal_histograms-invertible.svg)
>
> Each histogram counts 10,000 values with a mean of 0, in bins 0.25 wide:
>
> | `sd` | Tallest bar | Values between -1 and 1 | Lowest and highest values |
> | --: | --: | --: | --: |
> | 0.5 | 1943 | 95% | -2.0 and 2.2 |
> | 1 | 1026 | 68% | -3.5 and 3.7 |
> | 2 | 515 | 37% | -7.4 and 8.1 |

The image link will not work until the file is in the `exercism/images` repo.

## The skill

The skill is in `.claude/skills/accessible-plot/`. Given basic ggplot2 code, it applies the formatting, saves the files, and drafts the alt text and description. The R helper file also works without Claude.

The helper refuses to save a plot if:

- it has no alt text
- it is meant to be inverted but contains color
- anything except the grid lines has less than 3:1 contrast with the page, in light or dark mode

## Decisions made

- **Monochrome by default.** Exercism's [Markdown docs](https://exercism.org/docs/building/markdown/markdown) support both `-invertible` images and `-light`/`-dark` pairs. One file is simpler, and black on white gives the most contrast. Pairs are still available for plots that need color.
- **SVG rather than PNG.** It stays sharp when zoomed. Text is stored as shapes, so it looks the same on every device.
- **No dark-mode CSS inside the SVG.** That follows the browser or system setting, but Exercism users can choose a theme on the site itself.
- **The text must work without the image.** This was BNAndras's suggestion on the forum. Alt text gives the main message, and a description visible to everyone gives the detail, as [W3C recommends for complex images](https://www.w3.org/WAI/tutorials/images/complex/).
- **Never rely on color alone.** Groups also need labels, shapes or separate panels.

## What was checked

- The histogram was viewed in Chrome on the site's light and dark background colors, using the site's invert filter, at desktop and phone widths.
- The lowest contrast in the histogram, ignoring grid lines, is 21:1 in light mode and 13.5:1 in dark mode.
- The helper was tested with a color plot, and with faulty plots that it should reject.

Not checked: the live website, a screen reader, or a color-blindness simulator. The Harvard page on BethanyG's list blocked automated access, so its advice has not been taken into account.

## Decisions deferred

- **Which plots to add, and where.** Uniform, binomial and Poisson distributions are candidates for `randomness/about.md`.
- **Publishing the image.** It needs a pull request to [exercism/images](https://github.com/exercism/images), merged before the change to `about.md`.
- **A common Exercism style.** If one is agreed, the theme and palette are in one file and easy to change.
- **Where the skill should live.** It is in the R track for now, but most of the rules apply to any track.
- **Review by people with low vision or who use screen readers.** Automated checks do not replace this. Volunteers would be very welcome.
- **Old files.** `random_normal-light.svg`, `random_normal-dark.svg` and `sample plots.pptx` are still in `randomness/.graphics/`, and could be removed.
