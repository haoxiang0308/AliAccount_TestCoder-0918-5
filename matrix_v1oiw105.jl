# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("转置后的矩阵:")
println(transposed_matrix)

# 创建一个随机矩阵作为示例
random_matrix = rand(3, 4)
println("随机矩阵:")
println(random_matrix)

# 转置随机矩阵
transposed_random = transpose(random_matrix)
println("转置后的随机矩阵:")
println(transposed_random)