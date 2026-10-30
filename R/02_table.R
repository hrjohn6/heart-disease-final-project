
# Function to create the Heart Disease summary table

make_heart_table <- function(heart) {
  
  # Count patients with and without heart disease
  heart_summary <- dplyr::count(heart, heart_disease)
  
  # Calculate percentages
  heart_summary$percentage <- round(
    100 * heart_summary$n / sum(heart_summary$n),
    1
  )
  
  # Create formatted table
  knitr::kable(
    heart_summary,
    col.names = c(
      "Heart Disease",
      "Number of Patients",
      "Percent"
    ),
    caption = "Distribution of heart disease among patients",
    digits = 1
  ) |>
    kableExtra::kable_styling(
      full_width = FALSE,
      position = "center"
    )
}
