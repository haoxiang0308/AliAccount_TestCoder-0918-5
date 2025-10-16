# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate product of array elements
function calculate_product(arr)
    return prod(arr)
end

# Function to find maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to find minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample Array: ", sample_array)

# Perform operations
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Product: ", calculate_product(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))

# Another example with different numbers
another_array = [2.5, 4.7, 1.2, 8.9, 3.6]
println("\nAnother Array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Maximum: ", find_maximum(another_array))
println("Minimum: ", find_minimum(another_array))