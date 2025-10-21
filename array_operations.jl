# Julia script to perform basic array operations like sum and mean

using Statistics

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Example array
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Perform operations
array_sum = calculate_sum(numbers)
array_mean = calculate_mean(numbers)

println("Array: ", numbers)
println("Sum: ", array_sum)
println("Mean: ", array_mean)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Example with floating point numbers
float_numbers = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float Array: ", float_numbers)
println("Sum: ", calculate_sum(float_numbers))
println("Mean: ", calculate_mean(float_numbers))

# Example with negative numbers
mixed_numbers = [-5, -2, 0, 3, 7]
println("\nMixed Array: ", mixed_numbers)
println("Sum: ", calculate_sum(mixed_numbers))
println("Mean: ", calculate_mean(mixed_numbers))