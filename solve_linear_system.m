function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    if cond_num > 1e12
        warning('矩阵条件数很大，可能为病态矩阵，解可能不准确');
    end
    
    % 求解线性方程组
    if cond_num < 1e12
        % 使用左除法求解（最常用的方法）
        solution = A \ b;
    else
        % 对于病态矩阵，使用伪逆求解
        solution = pinv(A) * b;
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    fprintf('解的残差范数: %e\n', residual);
    
    % 如果残差很小，说明解是准确的
    if residual < 1e-10
        fprintf('解是准确的\n');
    else
        fprintf('解可能不够准确\n');
    end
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
    
    fprintf('示例1 - 三元线性方程组:\n');
    disp('系数矩阵 A:');
    disp(A);
    disp('常数向量 b:');
    disp(b);
    
    solution = solve_linear_system(A, b);
    disp('解向量 x:');
    disp(solution);
    
    % 验证解
    fprintf('验证 A*x = b:\n');
    disp(A * solution);
    disp('实际 b 值:');
    disp(b);
    
    fprintf('\n');
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2;
          1, -1];
    b2 = [7; 1];
    
    fprintf('示例2 - 二元线性方程组:\n');
    disp('系数矩阵 A2:');
    disp(A2);
    disp('常数向量 b2:');
    disp(b2);
    
    solution2 = solve_linear_system(A2, b2);
    disp('解向量 x2:');
    disp(solution2);
    
    % 验证解
    fprintf('验证 A2*x2 = b2:\n');
    disp(A2 * solution2);
    disp('实际 b2 值:');
    disp(b2);
end

% 运行示例
example_usage();