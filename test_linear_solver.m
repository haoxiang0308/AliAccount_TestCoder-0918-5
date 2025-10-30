% Test script for the linear equation solver
clear all; close all; clc;

% Example 1: Simple 2x2 system
% 2x + 3y = 7
% x - y = 1
A1 = [2, 3; 1, -1];
b1 = [7; 1];

fprintf('Example 1:\n');
solution1 = solve_linear_system(A1, b1);

% Example 2: 3x3 system
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
b2 = [9; 8; 3];

fprintf('\nExample 2:\n');
solution2 = solve_linear_system(A2, b2);

% Verify the solution for example 2
fprintf('\nVerification A*x = b:\n');
result = A2 * solution2;
fprintf('Calculated b values: [%.6f; %.6f; %.6f]\n', result(1), result(2), result(3));
fprintf('Expected b values:   [%.6f; %.6f; %.6f]\n', b2(1), b2(2), b2(3));