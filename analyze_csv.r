# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "data.csv" with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary_stats <- summary(data)
print(summary_stats)

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print column names
print("Column names:")
print(names(data))

# If numeric columns exist, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Statistics for numeric columns:")
  numeric_data <- data[numeric_cols]
  print(sapply(numeric_data, function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}