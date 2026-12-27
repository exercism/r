pythagorean_triplet <- function(n) {
  # From a + b + c = n and a^2 + b^2 = c^2, b = n * (n - 2a) / (2 * (n - a))
  a <- seq_len(n %/% 3)
  numerator <- n * (n - 2 * a)
  denominator <- 2 * (n - a)
  b <- numerator / denominator
  found <- numerator %% denominator == 0 & a < b
  Map(function(a, b) c(a, b, n - a - b), a[found], b[found])
}
