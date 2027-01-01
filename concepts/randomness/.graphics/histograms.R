# Histograms of rnorm() output for three standard deviations.
# Run from the repo root: Rscript concepts/randomness/.graphics/histograms.R

source(".claude/skills/accessible-plot/scripts/exercism_plot.R")

set.seed(42)
n <- 10000
std_devs <- c(0.5, 1, 2)
samples <- data.frame(
  sd = rep(std_devs, each = n),
  value = rnorm(n * length(std_devs), mean = 0, sd = rep(std_devs, each = n))
)

p <- ggplot(samples, aes(value)) +
  geom_histogram(binwidth = 0.25, boundary = 0, fill = "black", color = "black", linewidth = 0.3) +
  facet_wrap(~sd, ncol = 1, axes = "all_x", axis.labels = "margins", labeller = as_labeller(\(sd) paste("sd =", sd))) +
  scale_x_continuous(breaks = seq(-8, 8, 2)) +
  scale_y_continuous(breaks = c(0, 1000, 2000), expand = expansion(mult = c(0, 0.05))) +
  labs(
    x = "Value",
    y = "Count",
    alt = "Three histograms of 10,000 random values from rnorm(), all centered on 0.
      As sd increases from 0.5 to 1 to 2, the bell shape becomes lower and wider.
      Described in the text below."
  ) +
  theme_exercism()

save_invertible(p, "normal_histograms", dir = "concepts/randomness/.graphics", slug = "randomness", height = 8)

# Figures for the text description
print(aggregate(value ~ sd, samples, \(x) {
  c(
    within_1 = mean(abs(x) <= 1),
    tallest_bar = max(table(floor(x / 0.25))),
    min = min(x),
    max = max(x)
  )
}))
