# Function to load and prepare the Heart Disease dataset

load_heart_data <- function(file_path) {
  
  # Read the dataset
  heart <- read.csv(
    file_path,
    header = FALSE,
    na.strings = "?",
    strip.white = TRUE
  )
  
  # Add variable names
  names(heart) <- c(
    "age",
    "sex",
    "cp",
    "trestbps",
    "chol",
    "fbs",
    "restecg",
    "thalach",
    "exang",
    "oldpeak",
    "slope",
    "ca",
    "thal",
    "num"
  )
  
  # Create a binary heart disease variable
  heart$heart_disease <- ifelse(
    heart$num > 0,
    "Yes",
    "No"
  )
  
  # Convert heart disease into a factor
  heart$heart_disease <- factor(
    heart$heart_disease,
    levels = c("No", "Yes")
  )
  
  # Return the prepared dataset
  return(heart)
}