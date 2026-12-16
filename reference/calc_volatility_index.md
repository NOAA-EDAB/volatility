# Calculates the Null-Normalized Volatility metric for a time series

The Null-Normalized volatility index is the ratio of the coefficient of
variation of local variances (\\CV\_{\sigma ^2}\\) to the estimated
empirical baseline floor of a homoskedastic (constant variance) time
series over window size \\m\\.

## Usage

``` r
calc_volatility_index(y, window_size = 20, overlapping = TRUE)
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

list

- asymptotic:

  Asymptotic Volatility Index - Based on theory of non overlapping
  windows

- empirical:

  Empirical Volatility Index (NNVI) - Based on estimated empirical
  baseline due to overlapping windows

- confidence95:

  2.5th and 97.5th percentiles for the empirical index

## Volatility Index

\$\$NNVI = \frac{CV\_{\sigma^2}}{E(CV\_{null})}\$\$
