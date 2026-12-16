rm(list=ls())
graphics.off()

# Load package
library(Rssa)

# Load data
load_temperature <- function(path) {
  raw <- read.csv(path, fileEncoding = "UTF-8-BOM", check.names = FALSE)
  key <- gsub("[^A-Za-z]", "", names(raw))
  if (sum(key == "SuhuUdaraC") != 1L || sum(key == "Tanggal") != 1L)
    stop("Expected unique columns Tanggal and Suhu Udara (C)")
  if (nrow(raw) != 120L) stop("Expected exactly 120 monthly rows")
  dates <- as.Date(raw[[which(key == "Tanggal")]], "%d/%m/%Y")
  if (!identical(dates, seq(as.Date("2013-07-01"), by = "month", length.out = 120)))
    stop("Expected consecutive months July 2013 to June 2023")
  values <- suppressWarnings(as.numeric(raw[[which(key == "SuhuUdaraC")]]))
  if (!all(is.finite(values))) stop("Expected 120 finite numeric temperatures")
  values
}
data_file <- if (file.exists("data/DataUdaraJakarta.csv")) "data/DataUdaraJakarta.csv" else if (file.exists("../data/DataUdaraJakarta.csv")) "../data/DataUdaraJakarta.csv" else "DataUdaraJakarta.csv"
data <- load_temperature(data_file)
n = length(data); n
P = round(n*0.2, 0)
insample = data[1:(n-P)]
n1 = length(insample)

outsample = data[(n-P+1):n]
outsample

# Window Length (L) parameter
L = n1/2        # Trial and error (L <= N/2)
K = n1 - L + 1

# 1. Decomposition
## EMBEDDING ##
Z = as.matrix(insample)
Z
x = embed(Z, L) ; x
id = 1:L
y = rbind(id, x)
y
w = as.matrix(y)
sort = w[, order(-w[1,])]

THankel = as.matrix(sort[-1,(1:L)])

Hankel = t(THankel)

## SVD ##
trajectory = Hankel%*%t(Hankel)
dim(trajectory)

# Eigenvalues
e.value = eigen(trajectory)$values
e.value

total = sum(e.value)
## Energy share of the uncentered trajectory matrix
propv = e.value/total
kumv = cumsum(propv)

# Cumulative variance explained by eigenvectors
kumv

# Eigenvectors (for determining grouping)
e.vector = eigen(trajectory)$vectors
e.vector

# Singular value decomposition with Rssa
S = ssa(insample, L = L, kind = "1d-ssa")
S

# Scree plot of eigenvalues
plot(S)

# 1D eigenvector plot
plot(S, type = "vectors", plot.method="matplot", idx = 1:10)
# 2D paired eigenvector plot
plot(S, type = "paired", idx = 1:10) # (1:L-1)

# 2. Reconstruction
## Grouping ##
r = reconstruct(S, groups = list(Trend = c(1), Season1 = c(2:3), Season2 = c(4:5), Season3 = c(6:7)))
r
plot(wcor(S, groups = list(Trend = c(1), Season1 = c(2:3), Season2 = c(4:5), Season3 = c(6:7)), len = P))

## Diagonal Averaging ##
komponen = cbind(r$Trend, r$Season1, r$Season2, r$Season3)

diagonal.averaging = rowSums(komponen)
diagonal.averaging

# Linear Recurrent Formula (LRF)
# Each group uses its own reconstructed series, oldest to newest.
groups <- list(Trend = 1, Season1 = 2:3, Season2 = 4:5, Season3 = 6:7)
recurrence <- function(fit, series, prediction) {
  coefficients <- lrr(fit, groups = groups)
  out <- lapply(names(groups), function(g) {
    a <- as.numeric(coefficients[[g]])
    x <- as.numeric(tail(series[[g]], length(a)))
    stopifnot(abs(sum(a * x) - prediction[[g]][1]) < 1e-6)
    list(a = a, x = x)
  })
  setNames(out, names(groups))
}
## Recurrent Forecasting ##
forecast = rforecast(S, groups = list(Trend = c(1), Season1 = c(2:3), Season2 = c(4:5), Season3 = c(6:7)), len = P)
forecast

hasil.forecast = as.matrix(forecast$Trend + forecast$Season1 + forecast$Season2 + forecast$Season3)
hasil.forecast

fit96 <- recurrence(S, r, forecast)
# Test months 97:120 are never used to fit the two baselines.
predictions <- cbind(SSA = as.numeric(hasil.forecast),
                     seasonal = rep(tail(insample, 12), length.out = P),
                     calendar = rep(rowMeans(matrix(insample, nrow = 12)), length.out = P))
errors <- outsample - predictions
print(rbind(bias = colMeans(errors), MAD = colMeans(abs(errors)),
            MAPE = colMeans(abs(errors / outsample)) * 100))
## Forecast accuracy ##
residu = outsample - hasil.forecast
residu
MAD = (sum(abs(residu))/(length(outsample)))
MAD
MSE = (sum(residu^2)/(length(outsample)))
MSE
PEI = (residu/outsample)*100
MAPE = (sum(abs(PEI)))/(length(outsample))
MAPE

# Forecast using the complete dataset
S.complete = ssa(data, L = L, kind = "1d-ssa")
r.complete = reconstruct(S.complete, list(Trend = c(1), Season1 = c(2:3), Season2 = c(4:5), Season3 = c(6:7)), len = 12)
komponen.complete = cbind(r.complete$Trend, r.complete$Season1, r.complete$Season2, r.complete$Season3)
diag.avr.complete = rowSums(komponen.complete)
forecast.complete = rforecast(S.complete, list(Trend = c(1), Season1 = c(2:3), Season2 = c(4:5), Season3 = c(6:7)), len = 12)
hasil.forecast.complete = as.matrix(forecast.complete$Trend + forecast.complete$Season1 + forecast.complete$Season2 + forecast.complete$Season3)
hasil.forecast.complete

fit120 <- recurrence(S.complete, r.complete, forecast.complete)
print(sapply(list(fit96, fit120), function(fit)
  sum(vapply(fit, function(g) sum(g$a * g$x), numeric(1)))))
## Plot
# Complete actual data
data.complete = as.matrix(data)
data.comp.kosong = matrix(NA, 12)
data.comp.gab = rbind(data.complete, data.comp.kosong)
dim(data.comp.gab)

# Complete reconstructed (fitted) data
data.pred.comp = as.matrix(diag.avr.complete)
data.pred.kosong = matrix(NA, 12)
data.pred.gab = rbind(data.pred.comp, data.pred.kosong)
dim(data.pred.gab)

# Forecast data appended to complete series length
forecast.kosong = matrix(NA, n)
forecast.gab = rbind(forecast.kosong, hasil.forecast.complete)
dim(forecast.gab)

# Plot forecasting results
ts.plot(cbind(data.comp.gab, data.pred.gab, forecast.gab), main = paste("Suhu data Aktual, Prediction & Forecasting by SSA"), col = c("blue", "red", "orange"))
legend("bottomright", c("Aktual", "Prediction", "Forecasting"), col = c("blue", "red", "orange"), lty = c(1, 1, 1), cex = 0.7)

