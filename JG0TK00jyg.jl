# Basic Array Operations in Julia

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate both sum and mean
function array_stats(arr)
    s = calculate_sum(arr)
    m = calculate_mean(arr)
    return s, m
end

# Example usage
println("Basic Array Operations in Julia")
println("--------------------------------")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate sum
array_sum = calculate_sum(sample_array)
println("Sum of array: ", array_sum)

# Calculate mean
array_mean = calculate_mean(sample_array)
println("Mean of array: ", array_mean)

# Calculate both using the combined function
s, m = array_stats(sample_array)
println("Using combined function - Sum: ", s, ", Mean: ", m)

# Test with another array
test_array = [10, 20, 30, 40, 50]
println("\nTest array: ", test_array)
test_sum, test_mean = array_stats(test_array)
println("Sum: ", test_sum, ", Mean: ", test_mean)