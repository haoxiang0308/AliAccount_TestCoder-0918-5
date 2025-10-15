# R script to load a CSV file and print summary statistics

# Load required library (if needed for specific functions)
# library(readr)  # Alternative CSV loading library

# Function to load CSV and print summary statistics
load_and_summarize <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  cat("Dataset dimensions:", dim(data), "\n")
  cat("\nColumn names:\n")
  print(names(data))
  
  cat("\nFirst few rows:\n")
  print(head(data))
  
  cat("\nSummary statistics:\n")
  print(summary(data))
  
  cat("\nData types of each column:\n")
  print(sapply(data, class))
  
  return(data)
}

# Example usage (replace 'your_file.csv' with the actual file path)
# loaded_data <- load_and_summarize("your_file.csv")

# If you want to run with a specific file, uncomment the line below and replace with your file path:
# load_and_summarize("data.csv")