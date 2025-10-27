# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "data.csv"  # Change this to your actual CSV file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional statistics if the dataset contains numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Standard Deviations for Numeric Columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
  
  print("Means for Numeric Columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
}

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column names:")
print(names(data))
