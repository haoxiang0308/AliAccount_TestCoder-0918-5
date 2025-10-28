# 创建一个矩阵并进行转置操作
println("创建一个3x3的矩阵:")
A = [1 2 3; 4 5 6; 7 8 9]
display(A)

println("\n对矩阵进行转置:")
A_transpose = transpose(A)
display(A_transpose)

println("\n使用单引号(')进行转置:")
A_transpose2 = A'
display(A_transpose2)

# 创建一个随机矩阵并转置
println("\n创建一个随机2x4矩阵:")
B = rand(2, 4)
display(B)

println("\n对随机矩阵进行转置:")
B_transpose = B'
display(B_transpose)