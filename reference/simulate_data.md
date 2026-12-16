# simulate time series.

Either stationary time series, or non stationary (1st or second order)
non stationarity is coded to increase linearly with time

## Usage

``` r
simulate_data(
  n,
  sigma = 1,
  lambda = FALSE,
  homo = TRUE,
  trend = c("none", "linear", "sinusoid", "both")
)
```

## Arguments

- n:

  length of the time series

- sigma:

  Standar deviation of the Gaussian error (Default = 1)

- lambda:

  Boolean. Should the time series exponential growth in variance
  (Default = FALSE)

- homo:

  Boolean. Should the time series incorporate homoskedasticity (Default
  = TRUE)

- trend:

  Character. Form of trend: "none", "linear", "sinusoid", "both"

## Value

vector

## Model
