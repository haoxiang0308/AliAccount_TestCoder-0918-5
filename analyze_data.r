# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
data <- read.csv("data.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print dimensions of the data
print(paste("Data dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print first few rows
head(data)