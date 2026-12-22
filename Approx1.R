x <- c(0, 1, 3, 4)
y <- c(2, 4, 9, 12)

approx(
  x,
  y,
  xout = 2
)

approx(
  x,
  y,
  xout = c(0.5, 1.5, 2.5, 3.5)
)