# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来进行转置 (等价于transpose函数)
transposed_matrix2 = matrix'

println("\n使用 ' 运算符进行转置的结果:")
println(transposed_matrix2)

# 创建一个非方阵进行演示
rect_matrix = [1 2 3 4; 5 6 7 8]

println("\n原始非方阵:")
println(rect_matrix)

println("\n非方阵的转置:")
println(transpose(rect_matrix))