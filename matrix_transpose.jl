# 创建矩阵并进行转置操作的Julia代码

# 创建一个3x3的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A^T:")
display(A_transpose)

# 使用 ' 符号进行转置（另一种写法）
A_transpose2 = A'

println("\n使用 ' 符号进行转置的结果:")
display(A_transpose2)

# 创建一个2x4的矩阵进行测试
B = [1 2 3 4; 5 6 7 8]

println("\n原始矩阵 B (2x4):")
display(B)

println("\n转置后的矩阵 B^T (4x2):")
display(transpose(B))