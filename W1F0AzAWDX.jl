# Create a matrix and perform transpose operation

# Create a 3x3 matrix
matrix = [
    1 2 3;
    4 5 6;
    7 8 9
]

println("Original Matrix:")
display(matrix)
println()

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("Transposed Matrix:")
display(transposed_matrix)
println()

# Alternative syntax for transpose
transposed_matrix_alt = matrix'
println("Transposed Matrix (using ' operator):")
display(transposed_matrix_alt)
println()

# Create another example with a non-square matrix
matrix2 = [
    1 2 3 4;
    5 6 7 8
]

println("Second Matrix (2x4):")
display(matrix2)
println()

println("Transposed Second Matrix (4x2):")
display(transpose(matrix2))