# R script to load CSV file and print summary statistics

# Load CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
print(summary(data))

# Print structure of the dataset
str(data)

# Print first few rows
cat("\nFirst 6 rows:\n")
print(head(data))