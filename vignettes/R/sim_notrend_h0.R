# Simulation study to determine how well the metric would behave for short
# time series lengths

sim_notrend_h0_scenarios <- function() {
  nsims <- 1000
  sigma <- 1
  n_vec <- c(30, 40, 50, 60, 80, 100, 200, 500)
  window_size_vec <- c(5, 6, 7, 8, 9, 10, 15, 20)

  sim_df_baseline <- expand.grid(n = n_vec, m = window_size_vec)
  sim_df_baseline$lower <- NA
  sim_df_baseline$upper <- NA
  sim_df_index <- sim_df_baseline
  for (n in n_vec) {
    for (window_size in window_size_vec) {
      ll <- volatility::calc_empirical_baseline(
        n,
        nsims,
        window_size,
        sigma = sigma
      )
      res <- rev(ll$baseline / ll$quantiles)
      sim_df_index[
        sim_df_index$n == n & sim_df_index$m == window_size,
        c("lower", "upper")
      ] <- res
      sim_df_baseline[
        sim_df_baseline$n == n & sim_df_baseline$m == window_size,
        c("lower", "upper")
      ] <- ll$quantiles
    }
  }

  return(list(sim_df_index = sim_df_index, sim_df_baseline = sim_df_baseline))
}


plot_scenarios <- function(data, type, by) {
  if (type == "baseline") {
    sim_df_baseline <- data$sim_df_baseline
  } else {
    sim_df_index <- data$sim_df_index
  }

  if (type == "baseline" & by == "n") {
    ## Plot estimate interval of the baseline value by n, m
    p <- ggplot2::ggplot(sim_df_baseline, ggplot2::aes(x = factor(m), y = 1)) +

      # Interval bars
      ggplot2::geom_errorbar(
        ggplot2::aes(ymin = lower, ymax = upper),
        width = 0.25,
        color = "#2c3e50",
        linewidth = 0.8
      ) +

      # Define the lower and upper bounds as points
      ggplot2::geom_point(
        ggplot2::aes(y = lower),
        color = "#2980b9",
        size = 2
      ) +
      ggplot2::geom_point(
        ggplot2::aes(y = upper),
        color = "#2980b9",
        size = 2
      ) +

      # Separate panel for each value of m
      ggplot2::facet_wrap(~n, labeller = ggplot2::label_both, nrow = 2) +

      # Label the plot and apply a theme
      ggplot2::labs(
        title = "Baseline Bounds For Sample Size (n) and Window Size (m)",
        x = "Window Size (m)",
        y = "Interval [2.5%, 97.5%]"
      ) +
      ggplot2::theme_minimal(base_size = 12) +
      ggplot2::theme(
        panel.grid.minor = ggplot2::element_blank(),
        strip.text = ggplot2::element_text(face = "bold"),
        axis.text.x = ggplot2::element_text(angle = -90, vjust = 1, hjust = 1)
      )
  } else if (type == "baseline" & by == "m") {
    ## Reverse plotting of n, m
    p <- ggplot2::ggplot(sim_df_baseline, ggplot2::aes(x = factor(n), y = 1)) +

      # Interval bars
      ggplot2::geom_errorbar(
        ggplot2::aes(ymin = lower, ymax = upper),
        width = 0.25,
        color = "#2c3e50",
        linewidth = 0.8
      ) +

      # Define the lower and upper bounds as points
      ggplot2::geom_point(
        ggplot2::aes(y = lower),
        color = "#2980b9",
        size = 2
      ) +
      ggplot2::geom_point(
        ggplot2::aes(y = upper),
        color = "#2980b9",
        size = 2
      ) +

      # Separate panel for each value of m
      ggplot2::facet_wrap(~m, labeller = ggplot2::label_both, nrow = 2) +

      # Label the plot and apply a theme
      ggplot2::labs(
        title = "Baseline Bounds For Sample Size (n) and Window Size (m)",
        x = "Time Series Length (n)",
        y = "Interval [2.5%, 97.5%]"
      ) +
      ggplot2::theme_minimal(base_size = 12) +
      ggplot2::theme(
        panel.grid.minor = ggplot2::element_blank(),
        strip.text = ggplot2::element_text(face = "bold"),
        axis.text.x = ggplot2::element_text(angle = -90, vjust = 1, hjust = 1)
      )
  } else if (type == "index" & by == "m") {
    #########################
    # Plot the index in the same way
    p <- ggplot2::ggplot(sim_df_index, ggplot2::aes(x = factor(n), y = 1)) +
      # Reference line for the true value
      ggplot2::geom_hline(
        yintercept = 1,
        linetype = "dashed",
        color = "red",
        linewidth = 0.7
      ) +

      # Interval bars
      ggplot2::geom_errorbar(
        ggplot2::aes(ymin = lower, ymax = upper),
        width = 0.25,
        color = "#2c3e50",
        linewidth = 0.8
      ) +

      # Define the lower and upper bounds as points
      ggplot2::geom_point(
        ggplot2::aes(y = lower),
        color = "#2980b9",
        size = 2
      ) +
      ggplot2::geom_point(
        ggplot2::aes(y = upper),
        color = "#2980b9",
        size = 2
      ) +

      # Separate panel for each value of m
      ggplot2::facet_wrap(~m, labeller = ggplot2::label_both, nrow = 2) +

      # Label the plot and apply a theme
      ggplot2::labs(
        title = "Index Variability For Time Series Length (n) and Window Size (m)",
        subtitle = "Dashed red line indicates the true value (1.0)",
        x = "Time Series Length (n)",
        y = "Interval [2.5%, 97.5%]"
      ) +
      ggplot2::theme_minimal(base_size = 12) +
      ggplot2::theme(
        panel.grid.minor = ggplot2::element_blank(),
        strip.text = ggplot2::element_text(face = "bold"),
        axis.text.x = ggplot2::element_text(angle = -90, vjust = 1, hjust = 1)
      )
  } else {
    p <- ggplot2::ggplot(sim_df_index, ggplot2::aes(x = factor(m), y = 1)) +
      # Reference line for the true value
      ggplot2::geom_hline(
        yintercept = 1,
        linetype = "dashed",
        color = "red",
        linewidth = 0.7
      ) +

      # Interval bars
      ggplot2::geom_errorbar(
        ggplot2::aes(ymin = lower, ymax = upper),
        width = 0.25,
        color = "#2c3e50",
        linewidth = 0.8
      ) +

      # Define the lower and upper bounds as points
      ggplot2::geom_point(
        ggplot2::aes(y = lower),
        color = "#2980b9",
        size = 2
      ) +
      ggplot2::geom_point(
        ggplot2::aes(y = upper),
        color = "#2980b9",
        size = 2
      ) +

      # Separate panel for each value of m
      ggplot2::facet_wrap(~n, labeller = ggplot2::label_both, nrow = 2) +

      # Label the plot and apply a theme
      ggplot2::labs(
        title = "Index Variability For Time Series Length (n) and Window Size (m)",
        subtitle = "Dashed red line indicates the true value (1.0)",
        x = "Window size (m)",
        y = "Interval [2.5%, 97.5%]"
      ) +
      ggplot2::theme_minimal(base_size = 12) +
      ggplot2::theme(
        panel.grid.minor = ggplot2::element_blank(),
        strip.text = ggplot2::element_text(face = "bold"),
        axis.text.x = ggplot2::element_text(angle = -90, vjust = 1, hjust = 1)
      )
  }
  return(p)
}
