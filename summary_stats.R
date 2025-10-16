# Load a CSV file and print summary statistics

# Load the CSV file (assuming the file is named 'data.csv' in the working directory)
# You can change the file name as needed
data <- read.csv("data.csv")

# Print the structure of the dataset
print("Dataset Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print the first few rows of the dataset
print("First 6 rows:")
head(data)

# Additional statistics for numeric columns
print("Means for numeric columns:")
sapply(data[sapply(data, is.numeric)], mean, na.rm = TRUE)

print("Standard deviations for numeric columns:")
sapply(data[sapply(data, is.numeric)], sd, na.rm = TRUE)