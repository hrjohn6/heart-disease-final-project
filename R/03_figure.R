plot_age_by_disease <- function(heart) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Please install ggplot2: install.packages('ggplot2')")
  }

  ggplot2::ggplot(
    heart,
    ggplot2::aes(x = heart_disease, y = age)
  ) +
    ggplot2::geom_boxplot() +
    ggplot2::labs(
      title = "Age Distribution by Heart Disease Status",
      x = "Heart Disease",
      y = "Age (years)"
    ) +
    ggplot2::theme_minimal()
}
