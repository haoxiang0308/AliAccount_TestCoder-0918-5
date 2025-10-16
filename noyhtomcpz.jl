# Basic Array Operations in Julia

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Calculate the product of all elements
array_product = prod(arr)
println("Product of array elements: ", array_product)

# Calculate the standard deviation
array_std = std(arr)
println("Standard deviation of array: ", array_std)

# Calculate the variance
array_var = var(arr)
println("Variance of array: ", array_var)

# Create another array with random numbers
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)

# Perform operations on the random array
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))