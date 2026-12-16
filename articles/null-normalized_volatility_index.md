# Null-Normalized Volatility Index (NNVI)

``` r

library(volatility)
```

## Coefficient of Variation of Local Variances ($`\text{CV}_{\sigma^2}`$)

``` math
\text{CV}_{\sigma^2} = \frac{\text{Std}(\hat{\sigma}_t^2)}{\text{Mean}(\hat{\sigma}_t^2)}
```

- **Under Homoskedasticity:** The sample variances $`\hat{\sigma}_t^2`$
  follow a scaled Chi-squared distribution with m - 1 degrees of
  freedom. The standard deviation of sample variances is purely a
  function of (non-overlapping) window size $`m`$:

``` math
\text{Std}(\hat{\sigma}_t^2) \approx \sigma^2 \sqrt{2/m} 
```
Dividing by the mean ($`\sigma^2`$) cancels out the baseline scale,
yielding a small baseline noise value $`\approx \sqrt{2/m}`$.

- **Under Heteroskedasticity:** Real variance changes drive
  $`\text{Std}(\hat{\sigma}_t^2)`$ up significantly higher than sample
  noise. $`\text{CV}_{\sigma^2}`$ grows monotonically with the variance
  of the true volatility process.

## A relative index

Under homoskedasticity, since the baseline floor is dependent on the
window size alone, dividing by the baseline results in a value of 1:

``` math
\frac{\text{CV}_{\sigma^2}}{\sqrt{2/m}}\approx 1 
```
And under hetreoskedasticity, $`\text{CV}_{\sigma^2}`$ is larger than
expected relative to a homoskedastic series and therefore the relative
index exceeds 1.

``` math
\frac{\text{CV}_{\sigma^2}}{\sqrt{2/m}} > 1 
```

### Rolling windows

When using rolling windows, rather than non-overlapping windows the
homoskedastic baseline noise level will be lower than $`\sqrt{2 / m}`$
because overlapping windows damp the variance of the variance sequence.

When using a rolling window with a step size of 1, adjacent variance
estimates share m−1 data points. This shared data creates positive
covariance between adjacent variance estimates, which acts as a
moving-average smoother and compresses the total dispersion of the
sequence. Consequently the baseline is lower.

## In practice

For time series with small n, it is not feasable to use non overlapping
windows. To estimate the baseline, when using rolling windows, it is
necessary to estimate the baseline empirically using a Monte Carlo
simulation under the null hypothesis of homoskedasticity.

The Null-normalized volatility index (NNVI):

``` math
NNVI = \frac{\text{CV}}{E(CV_{null})}
```
is a measure of volatility compared to a homoskedastic time series (of
similar length, n using a window of length m.)

## Selecting a window size, m

This is a bias-variance trade off and requires balancing the reduction
of noise against temporal resolution.

If m is too small: Larger noise in estimated time series of variances
masking the underlying signal

If m is too large: Over smoothing leading, blurring any changes in
variance.

For annual data, think of m in terms of cycles. For example,

- m = 10 - captures decadal shifts
- m = 20 - captures generational shifts?

The number of data points, n, in the time series also plays a factor in
this choice since for n = 30, and m = 10 results in a time series of n -
m + 1 of local variances estimates.

As n decreases, there is a more pronounced “data loss” sine the number
of local variance estimates, k = n - m + 1 resulting in few data points
in which to make inferences. In addition small window sizes, which will
be inevitable, will result in larger noise more representative of
sampling rather than structural volatility.

As a rule of thumb, aim for about m = 5-7 years or $`\sqrt(n)`$ and try
to keep k ~ 20 data points
