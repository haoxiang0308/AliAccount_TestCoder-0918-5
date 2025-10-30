function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

% 检查输入参数
if nargin ~= 2
    error('需要两个输入参数：系数矩阵A和常数向量b');
end

% 检查矩阵维度是否匹配
[rows_A, cols_A] = size(A);
if isvector(b)
    b = b(:);  % 确保b是列向量
else
    error('b必须是向量');
end

if rows_A ~= length(b)
    error('矩阵A的行数必须与向量b的长度相同');
end

% 检查矩阵是否为方阵（对于唯一解的情况）
if cols_A ~= rows_A
    warning('系数矩阵不是方阵，可能无解或有无穷多解');
end

% 检查矩阵的秩以确定解的存在性和唯一性
rank_A = rank(A);
rank_Ab = rank([A, b]);

if rank_A ~= rank_Ab
    error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
elseif rank_A < cols_A
    warning('方程组有无穷多解，返回一个特解');
end

% 求解线性方程组
% 使用左除运算符，这是MATLAB中最有效的方法
x = A \ b;

% 验证解的正确性（可选）
residual = norm(A * x - b);
if residual > 1e-10
    warning('解的残差较大: %f', residual);
end

fprintf('线性方程组已成功求解\n');
fprintf('解向量 x = \n');
disp(x);
fprintf('残差 (A*x - b) 的范数: %e\n', residual);

end

% 示例用法
function example_usage()
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A = [2, 3, 1;
         1, -1, 2;
         3, 1, -1];
    b = [1; 4; 2];
    
    fprintf('示例1: 解线性方程组\n');
    x = solve_linear_system(A, b);
    
    % 示例2: 奇异矩阵（无唯一解）
    fprintf('\n示例2: 奇异矩阵\n');
    A2 = [1, 2; 2, 4];  % 行列式为0
    b2 = [3; 6];
    x2 = solve_linear_system(A2, b2);
end