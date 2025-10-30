# Julia script for basic array operations
# This script demonstrates sum and mean calculations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Example with floating point numbers
float_arr = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float array: ", float_arr)
println("Sum: ", sum(float_arr))
println("Mean: ", mean(float_arr))

# Example with 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
println(matrix)
println("Sum of all elements: ", sum(matrix))
println("Mean of all elements: ", mean(matrix))

# Using a randomly generated array
using Random
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum: ", sum(random_arr))
println("Mean: ", mean(random_arr))