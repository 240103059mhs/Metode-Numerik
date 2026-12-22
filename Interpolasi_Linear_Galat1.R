interpolasi_linear <- function(x0, y0, x1, y1, x) {
  y <- y0 + (y1 - y0) / (x1 - x0) * (x - x0)
  return(y)
}

f <- function(x) x^2

x_data <- c(1, 2)
y_data <- f(x_data)

x_grid <- seq(1, 2, length.out = 200)
y_true <- f(x_grid)

y_interp <- sapply(
  x_grid,
  function(x)
    interpolasi_linear(x_data[1], y_data[1],
                       x_data[2], y_data[2], x)
)

galat <- abs(y_true - y_interp)
galat_max <- max(galat)
x_galat_max <- x_grid[which.max(galat)]

cat("Nilai Asli f(1.5) =", f(1.5), "\n")
cat("Hasil Interpolasi di 1.5 =", interpolasi_linear(1, 1, 2, 4, 1.5), "\n")
cat("Galat di 1.5 =", abs(f(1.5) - interpolasi_linear(1, 1, 2, 4, 1.5)), "\n")
cat("Galat Maksimum =", galat_max, "\n")
cat("Terjadi di x =", x_galat_max, "\n")

plot(x_grid, y_true, type = "l", col = "black", lwd = 2,
     xlab = "x", ylab = "f(x)",
     main = "Fungsi Asli vs Interpolasi Linear")
lines(x_grid, y_interp, col = "red", lwd = 2, lty = 2)
points(x_data, y_data, pch = 19, col = "blue")
legend("topleft", legend = c("Asli f(x)=x^2", "Interpolasi"),
       col = c("black", "red"), lty = c(1, 2), lwd = 2)

plot(x_grid, galat, type = "l", col = "red", lwd = 2,
     xlab = "x", ylab = "Galat",
     main = "Galat Interpolasi Linear")
points(x_galat_max, galat_max, pch = 19, col = "blue")
text(x_galat_max, galat_max, paste0("Max = ", round(galat_max, 4)), pos = 3)