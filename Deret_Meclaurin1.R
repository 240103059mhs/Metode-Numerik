exp_series <- function(x, n) {
  
  k <- 0:(n - 1)
  sum(x^k / factorial(k))
}

sin_series <- function(x, n) {
  
  k <- 0:(n - 1)
  sum(((-1)^k) * x^(2 * k + 1) / factorial(2 * k + 1))
}

cos_series <- function(x, n) {
  
  k <- 0:(n - 1)
  sum(((-1)^k) * x^(2 * k) / factorial(2 * k))
}

exp_series(1, 5)
sin_series(0.5, 5)
cos_series(0.5, 5)