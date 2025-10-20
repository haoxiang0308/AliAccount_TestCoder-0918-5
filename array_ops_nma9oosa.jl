# Julia script for basic array operations
# Demonstrates sum, mean, and other common operations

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

# Calculate the product of all elements
array_product = prod(arr)
println("Product of array: ", array_product)

# Calculate standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Calculate variance
array_var = var(arr)
println("Variance: ", array_var)

# Square each element
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Filter even numbers
even_numbers = filter(x -> x % 2 == 0, arr)
println("Even numbers: ", even_numbers)

# Map a function to each element (multiply by 2)
doubled_arr = map(x -> x * 2, arr)
println("Doubled array: ", doubled_arr)