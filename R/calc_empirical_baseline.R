#' Calculate empirical baseline
#'
#' @description
#' Estimates the baseline value from a Monte Carlo simulation and plots the
#' sample distribution
#'
#' @param n Time series length
#' @param nsims Number of Monte Carlo samples
#' @param window_size Number of data point to use in variance estimate
#' @param sigma Standard deviation of time series
#'
#' @return list
#'
#' \item{p}{ggplot object. Empirical distribution of nnvi}
#' \item{baseline}{The empirical estmate of the baseline}
#' \item{quantiles}{2.5% and 97.5% quantiles}
#'
#' @export

calc_empirical_baseline <- function(n, nsims, window_size, sigma) {
  metrics <- volatility::run_simulations(
    n,
    nsims,
    window_size,
    sigma,
    lambda = FALSE,
    homo = TRUE,
    trend = "none",
    detrend = "none"
  )

  # baseline <- volatility::create_results_table(metrics)
  # baseline
  # baseline_cv <- sqrt(2 / window_size)
  # baseline_cv
  baseline_cv <- mean(metrics)
  quantiles <- c(quantile(metrics, .025), quantile(metrics, .975))
  rvi <- metrics / baseline_cv

  # now plot distribution of rvi's
  p <- rvi |>
    as.data.frame() |>
    ggplot2::ggplot(ggplot2::aes(x = rvi)) +
    ggplot2::geom_histogram(bins = 25, fill = "steelblue", color = "white") +
    ggplot2::theme_minimal() +
    ggplot2::ggtitle(paste0(
      "Homoskedastic Simulations: ",
      n,
      ". Window: ",
      window_size,
      ". Sigma:",
      sigma
    )) +
    ggplot2::xlab("NNVI") +
    ggplot2::ylab("Frequency")

  return(list(p = p, baseline = baseline_cv, quantiles = quantiles))
}
