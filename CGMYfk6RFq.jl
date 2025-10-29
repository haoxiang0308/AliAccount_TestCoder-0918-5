# Julia script for basic array operations

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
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

# Create another array for demonstration of other operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise addition
sum_arrays = arr[1:length(arr2)] .+ arr2
println("Element-wise addition (first 5 elements): ", sum_arrays)

# Element-wise multiplication
mult_arrays = arr[1:length(arr2)] .* arr2
println("Element-wise multiplication (first 5 elements): ", mult_arrays)