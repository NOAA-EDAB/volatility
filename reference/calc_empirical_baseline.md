# Calculate empirical baseline

Estimates the baseline value from a Monte Carlo simulation and plots the
sample distribution

## Usage

``` r
calc_empirical_baseline(n, nsims, window_size, sigma)
```

## Arguments

- n:

  Time series length

- nsims:

  Number of Monte Carlo samples

- window_size:

  Number of data point to use in variance estimate

- sigma:

  Standard deviation of time series

## Value

list

- p:

  ggplot object. Empirical distribution of nnvi

- baseline:

  The empirical estmate of the baseline

- quantiles:

  2.5% and 97.5% quantiles
