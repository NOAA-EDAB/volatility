# Coefficient of Variation of Local Variances (CV)Volatility Metrics

Volatility metric: Calculates the CV of local variances

## Usage

``` r
metric_cv_var(y, window_size = 20, overlapping = TRUE)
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

CV metric
