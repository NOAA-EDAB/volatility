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
  homo <- sqrt(2 / window_size)
  rvi <- cv / homo
  return(rvi)
}
