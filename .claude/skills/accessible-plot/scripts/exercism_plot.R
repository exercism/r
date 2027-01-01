# Shared helpers for plots in Exercism documents. Needs ggplot2 only.
# Usage, from the repo root:
#   source(".claude/skills/accessible-plot/scripts/exercism_plot.R")

library(ggplot2)

# Page backgrounds on exercism.org, read from the site CSS in December 2026
page_background <- c(light = "#FFFFFF", dark = "#302B42")

# Grid lines are decorative, so they are exempt from the contrast check. The
# light grey also has to stay visible when inverted
grid_color <- c(light = "#A6A6A6", dark = "#66617A")

# Colors for plots that need them. All have at least 3:1 contrast with the
# page. Never use color alone to carry meaning: add labels, shapes or facets.
exercism_palette <- function(dark = FALSE) {
  if (dark) {
    c("#56B4E9", "#E69F00", "#2BC49A", "#F0A3CC")
  } else {
    c("#0072B2", "#B34700", "#007A5A", "#A23B72")
  }
}

# Big text, thick lines, transparent background, minimal clutter
theme_exercism <- function(base_size = 24, dark = FALSE) {
  ink <- if (dark) "white" else "black"
  grid <- grid_color[[if (dark) "dark" else "light"]]

  theme_minimal(base_size = base_size) +
    theme(
      text = element_text(color = ink),
      axis.text = element_text(color = ink, size = rel(0.9)),
      axis.title = element_text(face = "bold"),
      axis.title.x = element_text(margin = margin(t = 10)),
      axis.title.y = element_text(margin = margin(r = 10)),
      axis.line.x = element_line(color = ink, linewidth = 1),
      axis.ticks.x = element_line(color = ink, linewidth = 1),
      strip.text = element_text(color = ink, face = "bold", size = rel(1), hjust = 0),
      plot.title = element_text(face = "bold", size = rel(1.1)),
      plot.title.position = "plot",
      panel.grid.major.x = element_blank(),
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_line(color = grid, linewidth = 0.6),
      panel.spacing = unit(1, "lines"),
      plot.background = element_rect(fill = "transparent", color = NA),
      panel.background = element_rect(fill = "transparent", color = NA),
      legend.background = element_rect(fill = "transparent", color = NA),
      legend.position = "none" # label data directly where possible
    )
}

# --- Contrast checks -------------------------------------------------------

relative_luminance <- function(rgb) {
  channel <- ifelse(rgb <= 0.04045, rgb / 12.92, ((rgb + 0.055) / 1.055)^2.4)
  sum(channel * c(0.2126, 0.7152, 0.0722))
}

contrast_ratio <- function(rgb1, rgb2) {
  lum <- sort(c(relative_luminance(rgb1), relative_luminance(rgb2)))
  (lum[2] + 0.05) / (lum[1] + 0.05)
}

# Every distinct fill or stroke in an SVG written by grDevices::svg(),
# as rows of red, green, blue, opacity (0 to 1)
svg_colors <- function(path) {
  svg <- paste(readLines(path, warn = FALSE), collapse = "\n")
  pattern <- "(fill|stroke)=\"rgb\\(([^)]*)\\)\" (fill|stroke)-opacity=\"([0-9.]+)\""
  found <- unique(regmatches(svg, gregexpr(pattern, svg))[[1]])
  if (length(found) == 0) stop("No colors recognised in ", path, call. = FALSE)
  channels <- strsplit(gsub("%", "", sub(pattern, "\\2", found)), ", *")
  rgb <- do.call(rbind, lapply(channels, as.numeric)) / 100
  unique(cbind(rgb, as.numeric(sub(pattern, "\\4", found))))
}

# Stop if any color except the grid has less than `minimum` contrast
check_contrast <- function(path, mode, name, inverted = FALSE, minimum = 3) {
  page <- col2rgb(page_background[[mode]])[, 1] / 255
  grid <- col2rgb(grid_color[[if (inverted) "light" else mode]])[, 1] / 255
  colors <- svg_colors(path)
  is_grid <- apply(colors, 1, \(x) all(abs(x[1:3] - grid) < 0.005))
  colors <- colors[!is_grid & colors[, 4] > 0, , drop = FALSE]

  ratios <- apply(colors, 1, \(x) {
    rgb <- if (inverted) 1 - x[1:3] else x[1:3]
    contrast_ratio(x[4] * rgb + (1 - x[4]) * page, page)
  })
  if (any(ratios < minimum)) {
    bad <- colors[ratios < minimum, , drop = FALSE]
    stop(
      name, " has contrast below ", minimum, ":1 in ", mode, " mode: ",
      paste(rgb(bad[, 1], bad[, 2], bad[, 3]), collapse = ", "),
      call. = FALSE
    )
  }
  message(name, ": lowest contrast in ", mode, " mode is ", round(min(ratios), 1), ":1")
}

# --- Saving ----------------------------------------------------------------

write_svg <- function(plot, path, width, height) {
  # grDevices::svg() draws text as shapes, so it looks the same on any device
  grDevices::svg(path, width = width, height = height, bg = "transparent")
  on.exit(grDevices::dev.off())
  print(plot)
}

required_alt_text <- function(plot) {
  alt <- plot$labels$alt
  if (!is.character(alt) || !nzchar(alt)) {
    stop("Add alt text to the plot with labs(alt = \"...\")", call. = FALSE)
  }
  gsub("\\s+", " ", alt)
}

print_markdown <- function(alt, file, slug) {
  cat("![", alt, "](https://assets.exercism.org/images/tracks/r/", slug, "/", file, ")\n", sep = "")
}

# Monochrome plots: one file, which the site inverts in dark mode
save_invertible <- function(plot, name, dir, slug, width = 8, height = 6) {
  alt <- required_alt_text(plot)
  file <- paste0(name, "-invertible.svg")
  temp <- tempfile(fileext = ".svg")
  on.exit(unlink(temp))
  write_svg(plot, temp, width, height)

  colors <- svg_colors(temp)[, 1:3, drop = FALSE]
  if (any(apply(colors, 1, \(x) diff(range(x))) > 0.01)) {
    stop("Inverting changes hues: use only black, white and grey, or save_light_dark()", call. = FALSE)
  }
  check_contrast(temp, "light", file)
  check_contrast(temp, "dark", file, inverted = TRUE)
  file.copy(temp, file.path(dir, file), overwrite = TRUE)
  print_markdown(alt, file, slug)
}

# Color plots: two files, which the site swaps. `make_plot` is a function of
# `dark` (TRUE or FALSE) that returns the plot
save_light_dark <- function(make_plot, name, dir, slug, width = 8, height = 6) {
  alt <- required_alt_text(make_plot(dark = FALSE))
  modes <- c("light", "dark")
  files <- paste0(name, "-", modes, ".svg")
  temps <- tempfile(modes, fileext = ".svg")
  on.exit(unlink(temps))

  for (i in 1:2) {
    write_svg(make_plot(dark = modes[i] == "dark"), temps[i], width, height)
    check_contrast(temps[i], modes[i], files[i])
  }
  file.copy(temps, file.path(dir, files), overwrite = TRUE)
  print_markdown(alt, files[1], slug) # the site finds the dark file itself
}
