%% Experiment 2: Ill-Conditioned slowdown for all Kaczmarz variations
% This experiment tests Cyclic Kaczmarz and Randomized Kaczmarz across
% various matrix condition numbers, demonstrating the slowdown of
% convergence for both row-selection schemes. 

clear all

% 1. Create a ill-conditioned matrices of varying magnitude
rng(1);

% Establish dimensions of matrix A
m = 500;
n = 100;
conditions = [1, 10, 50]; % establish number of direction clusters that is a multiple of the rows
num_cond = length(conditions); % number of matricies we are producing

% Initialize parameters
x_true = randn(n, 1);
x0 = zeros(n, 1);
maxIt = 5000;
tol = 10^(-9); 

% 2. Loop through condition numbers. Then plot RK and CK
figure;
hold on;
colors = colororder; % set colors

for c = 1:num_cond
    % Create an ill conditioned matrix
    A = gallery('randsvd', [m,n], conditions(c));
    condition_num = cond(A);
    fprintf('Condition number of the matrix is %.2f\n' , condition_num) % Check conditioning

    b = A * x_true;
    [x1, itCount1, residualVec1, errorVec1] = myKaczmarz(A, b, x0, maxIt, tol, x_true);
    [x2, itCount2, residualVec2, errorVec2] = myRK(A, b, x0, maxIt, tol, x_true);
    
    % plot RK and Cyclic Kaczmarz
    plot(1:itCount1, errorVec1, Color=colors(c,:), LineWidth=2, DisplayName=sprintf('CK (Cond = %g)', conditions(c)))
    plot(1:itCount2, errorVec2, '--', Color=colors(c,:), LineWidth=2, DisplayName=sprintf('RK (Cond = %g)', conditions(c)))
end

hold off
xlabel("Iteration Count", 'FontSize', 12)
ylabel("Approximation Error", 'FontSize', 12)
set(gca, 'FontSize', 12, 'LineWidth', 1);
title("Matrix Conditioning on Cyclic and Randomized Kaczmarz", 'FontSize', 16)
legend('FontSize', 12)
grid on