#' Calculates the Null-Normalized Volatility metric for a time series
#'
#' @description
#' The Null-Normalized volatility index is the ratio of the coefficient of variation of
#' local variances (\eqn{CV_{\sigma ^2}}) to the estimated empirical baseline floor of a
#' homoskedastic (constant variance) time series over window size \eqn{m}.
#'
#' @inheritParams get_local_variances
#'
#' @return list
#' \item{asymptotic}{Asymptotic Volatility Index - Based on theory of non overlapping windows}
#' \item{empirical}{Empirical Volatility Index (NNVI) - Based on estimated empirical baseline due to overlapping windows}
#' \item{confidence95}{2.5th and 97.5th percentiles for the empirical index}
#'
#' @section Volatility Index:
#'
#' \deqn{NNVI = \frac{CV_{\sigma^2}}{E(CV_{null})}}
#'
#' @export

calc_volatility_index <- function(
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
