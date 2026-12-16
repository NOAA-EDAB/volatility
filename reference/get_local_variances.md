# Calculate local variances of a time series

Estimates over either non overlapping chunks of the time series or
overlapping are available. Choice is often based on available time
series length

## Usage

``` r
get_local_variances(y, window_size = 20, overlapping = TRUE)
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

A vector of local variances
