# Perform Monte Carlo simulations

Simulation study

## Usage

``` r
run_simulations(
  n,
  nsims,
  window_size,
  sigma,
  lambda = FALSE,
  homo = TRUE,
  trend = c("none", "linear", "sinusoid", "both"),
  detrend = c("none", "linear", "diff", "rolling")
)
```
