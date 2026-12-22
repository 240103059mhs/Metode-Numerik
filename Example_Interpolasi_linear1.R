x <- c(2, 6)
y <- c(3, 11)

plot(x, y,
     pch = 19,
     xlab = "x",
     ylab = "f(x)",
     main = "Interpolasi Linear")

abline(lm(y ~ x), lwd = 2)

points(4, 7, pch = 19)

text(2, 3, "(2, 3)", pos = 2)
text(6, 11, "(6, 11)", pos = 4)
text(4, 7, "(4, 7)", pos = 3)