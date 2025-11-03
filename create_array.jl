# Create a multidimensional array in Julia
array = Array{Int64, 3}(undef, 3, 4, 2)  # 3D array of size 3x4x2

# Fill the array with some values
for i in 1:3
    for j in 1:4
        for k in 1:2
            array[i, j, k] = i * 100 + j * 10 + k
        end
    end
end

# Display the array
println("Original array:")
println(array)

# Generate a random filename using random UUID
using Random
random_name = join(rand('a':'z', 10))
filename = string("/workspace/", random_name, ".txt")  # Using text format to save arrays

# Save the array to the file
using DelimitedFiles
open(filename, "w") do io
    write(io, string(array))
end

println("Array saved to: ", filename)