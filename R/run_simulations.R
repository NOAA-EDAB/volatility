#' Perform Monte Carlo simulations
#'
#' @description
#' Simulation study
#'
#'
#' @export

run_simulations <- function(
  n,
  nsims,
  window_size,
  sigma,
  lambda = FALSE,
  homo = TRUE,
  trend = c("none", "linear", "sinusoid", "both"),
  detrend = c("none", "linear", "diff", "rolling")
) {
  detrend <- match.arg(detrend)
  trend <- match.arg(trend)
  metrics <- array(NA, dim = c(nsims))

  for (isim in 1:nsims) {
    # Simulate data set
    y <- simulate_data(n, sigma, lambda, homo, trend)

    # Remove trend
    # Handle non-stationary means based on selected method
    detrended <- detrend_data(y, window_size, detrend)

    metrics[isim] <- volatility::metric_cv_var(
      detrended,
      window_size = window_size
    )
  }

  return(metrics)
}
