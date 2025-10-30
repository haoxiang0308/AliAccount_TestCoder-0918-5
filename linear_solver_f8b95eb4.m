function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   solution - the solution vector x such that Ax = b

% Check if the inputs are valid
if size(A, 1) ~= size(A, 2)
    error('Matrix A must be square');
end

if size(A, 1) ~= length(b)
    error('Matrix A and vector b dimensions do not match');
end

% Check if the matrix is singular
if rcond(A) < eps
    warning('Matrix is singular or nearly singular');
    solution = NaN(size(b));
    return;
end

% Solve the linear system Ax = b
solution = A \ b;

% Display the result
fprintf('Linear system solution:\n');
for i = 1:length(solution)
    fprintf('x(%d) = %.6f\n', i, solution(i));
end

end