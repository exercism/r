---
name: accessible-plot
description: Turn ggplot2 code into an accessible plot for Exercism documents, working in light and dark mode, with alt text and a text description. Use when asked to create, format or fix a plot, graph, chart or histogram for a concept, exercise, approach or article on the R track.
---

# Accessible plots for Exercism documents

Input: basic ggplot2 code, or a description of the plot wanted.
Output: a script, one or two SVG files, and Markdown to paste into the document.

`scripts/exercism_plot.R` holds the theme, palette, contrast checks and save functions. Use it rather than repeating theme settings in each script. It needs only ggplot2.

## Steps

1. **Decide whether a plot is needed.** The document must make sense with the image deleted. If the text cannot carry the idea, fix the text first.
2. **Choose monochrome or color.** Prefer monochrome: one `-invertible.svg` file, which the site inverts in dark mode. Use color only when labels, facets or shapes are not enough; that needs a `-light.svg` and `-dark.svg` pair.
3. **Write the script** in the document's `.graphics/` directory, e.g. `concepts/<slug>/.graphics/<name>.R`. Keep the user's data and geoms, and apply the design rules below. `concepts/randomness/.graphics/histograms.R` is a complete example.
4. **Run it from the repo root.** The save functions stop if alt text is missing, if an invertible plot contains color, or if anything except grid lines has less than 3:1 contrast. Fix the plot; do not lower the threshold.
5. **Look at the result** in both modes and at phone width (see below). The checks cannot detect overlapping labels or clutter.
6. **Write the Markdown**: the image line the script prints, plus the text description.

## Saving

```r
source(".claude/skills/accessible-plot/scripts/exercism_plot.R")

# Monochrome: writes <name>-invertible.svg
p <- ggplot(...) + ... + labs(x = "...", y = "...", alt = "...") + theme_exercism()
save_invertible(p, "name", dir = "concepts/<slug>/.graphics", slug = "<slug>")

# Color: writes <name>-light.svg and <name>-dark.svg
make_plot <- function(dark) {
  ggplot(...) + ... +
    scale_color_manual(values = exercism_palette(dark)) +
    labs(..., alt = "...") +
    theme_exercism(dark = dark)
}
save_light_dark(make_plot, "name", dir = "concepts/<slug>/.graphics", slug = "<slug>")
```

Geoms default to black, so in `make_plot` set their color for dark mode, either from the palette or with `if (dark) "white" else "black"`.

## Design rules

- Keep the default 8 inch width and base size 24. Change `height` to suit the content. If labels collide, use fewer breaks, not smaller text.
- Lines: `linewidth = 2` or more. Points: `size = 4` or more.
- Use black for data. If a second shade is needed, use `grey35`.
- Label data directly or use facets. If a legend is unavoidable, add `theme(legend.position = "top")`.
- Never distinguish groups by color alone: add shape, line type or a label.
- Remove whatever carries no information: backgrounds, borders, minor grid lines, extra breaks.
- Smooth away noise that is not the point of the plot, e.g. with wider bins.
- Call `set.seed()` before generating random data.
- Give axes readable names, with units where they apply.
- Leave out a title that only repeats the surrounding heading.

## Text alternatives

- **Alt text**, in `labs(alt = )`: one to three sentences giving the chart type, what is plotted and the main message. End with where the full description is, e.g. "Described in the text below."
- **Description**, in the document beside the image and visible to everyone: what to notice, with a small table of key values if they matter. Compute the numbers from the plotted data.
- Do not say "as you can see", or refer to something only by color or position.

## Checking the appearance

Write an HTML page in a temporary directory that shows the image on `#ffffff` and on `#302b42`, at 600px and 300px wide. For an invertible image, add `style="filter:invert(100%)"` on the dark background. Take a screenshot with headless Chrome, or ask the user to open the page.

## Publishing

Images are not served from this repo. They go by pull request to [exercism/images](https://github.com/exercism/images), in `images/tracks/r/<slug>/`, and are then served from `https://assets.exercism.org/images/tracks/r/<slug>/`. Merge that before the document that uses them. Ask the user before opening any pull request.

In Markdown, reference only the `-light` file of a pair; the site finds the `-dark` one. The rules are in [Exercism's Markdown docs](https://exercism.org/docs/building/markdown/markdown).
