# Compute all metrics

Wrapper function to calculate all metrics at once

## Usage

``` r
compute_all_metrics(y, window_size = 20, overlapping = TRUE)
```

## Arguments

- y:

  Time series (vector)

- window_size:

  scalar. Width of the window over which variances are calculated

- overlapping:

  boolean. Whether to use overlapping (Default = TRUE) or not
  overlapping chunks (FALSE)
