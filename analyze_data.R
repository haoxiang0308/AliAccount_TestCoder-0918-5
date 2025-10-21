# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "data.csv" with your actual file path
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
str(data)

# Print dimensions of the data
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print first few rows
print("First 6 rows:")
print(head(data))

# If the dataset has numeric columns, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  print(sapply(data[numeric_cols], function(x) {
    c(Mean = mean(x, na.rm = TRUE),
      Median = median(x, na.rm = TRUE),
      SD = sd(x, na.rm = TRUE),
      Min = min(x, na.rm = TRUE),
      Max = max(x, na.rm = TRUE))
  }))
}