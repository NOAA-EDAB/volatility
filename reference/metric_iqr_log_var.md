# Interquartile Range of Log-Variances (IQR_log)

Volatility metric: Calculates the Interquartile range of the local
variances on the log scale

## Usage

``` r
metric_iqr_log_var(y, window_size = 20, overlapping = TRUE)
```

## Arguments

- y:

  Time series (vector)

- window_size:

  scalar. Width of the window over which variances are calculated

- overlapping:

  boolean. Whether to use overlapping (Default = TRUE) or not
  overlapping chunks (FALSE)

## Value

IQR metric
