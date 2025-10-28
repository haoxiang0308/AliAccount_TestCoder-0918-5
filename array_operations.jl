# Julia script for basic array operations
using Statistics

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate mean
array_mean = mean(arr)
println("Mean of array: ", array_mean)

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

# Square each element
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Filter even numbers
even_numbers = filter(x -> x % 2 == 0, arr)
println("Even numbers: ", even_numbers)