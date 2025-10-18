function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数与向量b的长度不匹配');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘解');
        x = A \ b;  % 使用最小二乘法求解
        return;
    end
    
    % 计算矩阵的行列式
    detA = det(A);
    if abs(detA) < eps
        error('系数矩阵是奇异的，方程组无唯一解');
    end
    
    % 使用左除运算求解线性方程组
    x = A \ b;
end