# Load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv('your_file.csv')

# Print the first few rows of the data
print('First few rows:')
print(head(data))

# Print summary statistics
print('Summary statistics:')
print(summary(data))

# Print the structure of the data
print('Data structure:')
print(str(data))