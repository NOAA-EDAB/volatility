# Simulation study

``` r

library(volatility)
source("R/sim_notrend_h0.R")
```

## Under homoskedasticity

### Case 1: IID. \$X_t \tilda N(0, \sigma^2)\$

Simulate `N` time series of length `n`, calculate the empirical baseline
and investigate the distribution of the index and the distribution of
the baseline estimate

``` r

data <- sim_notrend_h0_scenarios()
```

We can look at the results in a couple of ways, from the perspective of
the baseline estimate, or from the perspective of index estimate. The
baseline estimate influences the index; Smaller values of the lower
bound will lead to more skewed distributions of the index.

#### Baseline perspective

This figures below show the results of the simulation study. The
intervals shown are the upper 2.5th and 97.5th percentiles for the
distribution of the empirically estimated baseline based on 500
simulated time series of length `n`. Both figures plot the same data,
but oriented differently

![](simulation_study_files/figure-html/base-1.png)![](simulation_study_files/figure-html/base-2.png)

From the first figure we can see clearly that the longer the time
series, n, the tighter the distribution of the baseline regardless of
window size, m. From Figure 2 we can see the interval width is somewhat
constant over all window sizes, m, given a time series of length n. The
major take away is that the interval is shifted toward zero as the
window size is increased. This will result in an increase in the
skewness of the index distribution. See below

#### Index perspective

The intervals shown are the upper 2.5th and 97.5th percentiles for the
distribution of the volatility index based on 500 simulated time series
of length `n`. Again Both figures plot the same data, but oriented
differently

![Volatility index by time series
length](simulation_study_files/figure-html/index1-1.png)

Volatility index by time series length

![Volatility index by window
size](simulation_study_files/figure-html/index2-1.png)

Volatility index by window size

Figure 3 shows how skewness increases as window size, m, increases. The
extent of the skewness is a function of n and m. Even with time series
of moderate length there is some skewness. In Figure 4 we see this more
clearly; As n increases the distribution of the volatility index
tightens around the expected value of 1

To demonstrate the skewness we can simulate two data sets, one with a
large window size relative to the length of the time series

``` r

calc1 <- calc_empirical_baseline(n = 30, nsims = 500, window_size = 20, 1)
calc1$p
```

![](simulation_study_files/figure-html/skew1-1.png)

and one with a window size closer to the recommended value of sqrt(n)

``` r

calc2 <- calc_empirical_baseline(n = 30, nsims = 500, window_size = 5, 1)
calc2$p
```

![](simulation_study_files/figure-html/skew2-1.png)
