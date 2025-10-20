# 创建一个矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机命名的文件来保存这个操作
println("\n矩阵转置操作完成")