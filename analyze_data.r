# R script to load CSV file and print summary statistics

# Load CSV file (assuming the file is named 'data.csv' in the current directory)
# You can modify the file name as needed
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