#' Calculates the Relative Volatility metric for a time series
#'
#' @description
#' The relative volatility index is the ratio of the coefficient of variation of
#' local variances (\eqn{CV_{\sigma ^2}}) to the theoretical baseline floor of a
#' homoskedastic (constant variance) time series over window size \eqn{k}.
#' @inheritParams get_local_variances
#'
#' @return Relative Volatility Index
#'
#' @section Relative Volatility Index:
#'
#' \deqn{RVI = \frac{CV_{\sigma^2}}{\sqrt{2/k}}}
#'
#' @export

calc_relative_volatility_index <- function(
  y,
  window_size = 20,
  overlapping = TRUE
) {
  cv <- metric_cv_var(y, window_size, overlapping)
  print(cv)
  asymptotic_baseline <- sqrt(2 / window_size)
  # Empirical baseline
  mets <- run_simulations(
    n = length(y),
    nsims = 1000,
    window_size = window_size,
    sigma = 1,
    lambda = FALSE,
    homo = TRUE,
    trend = "none",
    detrend = "none"
  )
  print(mean(mets))
  rvi <- list()
  rvi$aymptotic <- cv / asymptotic_baseline
  rvi$empirical <- cv / mean(mets)
  rvi$confidence95 <- c(
    quantile(cv / mets, .025),
    quantile(cv / mets, .975)
  )

  return(rvi)
}
