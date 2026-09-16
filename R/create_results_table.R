#' print results in a table
#'
#'
#'
#'@export

create_results_table <- function(metrics) {
  mns <- t(apply(metrics, c(2, 3), mean))
  stds <- t(apply(metrics, c(2, 3), sd))
  lq <- t(apply(metrics, c(2, 3), quantile, 0.025))
  uq <- t(apply(metrics, c(2, 3), quantile, 0.975))
  colnames(mns) <- sigma_vec
  colnames(stds) <- sigma_vec

  metrics_summary <- rbind(
    `CV (Mean)` = mns[1, ],
    `CV (SD)` = stds[1, ],
    `CV (2.5%)` = lq[1, ],
    `CV (97.5%)` = uq[1, ]

    #`IQR (Mean)` = mns[2, ],
    #`IQR (SD)` = stds[2, ]
  )

  baseline <- metrics_summary

  return(baseline)
}
