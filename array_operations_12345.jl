# Julia script for basic array operations
using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Calculate variance
array_var = var(arr)
println("Variance: ", array_var)

# Element-wise operations
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Sum of squared elements
sum_of_squares = sum(squared_arr)
println("Sum of squares: ", sum_of_squares)