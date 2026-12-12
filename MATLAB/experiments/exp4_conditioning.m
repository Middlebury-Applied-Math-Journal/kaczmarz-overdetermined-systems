%% Experiment 5: Ill-Conditioned slowdown for all Kaczmarz variations
% This experiment tests Cyclic Kaczmarz and Randomized Kaczmarz across
% various matrix condition numbers, demonstrating the slowdown of
% convergence for both row-selection schemes. 

clear all

% 1. Create a ill-conditioned matrices of varying magnitude
rng(1);

% Establish dimensions of matrix A
m = 500;
n = 100;
conditions = [1, 10, 100, 1000]; % establish number of direction clusters that is a multiple of the rows
num_cond = length(conditions); % number of matricies we are producing

% Initialize parameters
x_true = randn(n, 1);
x0 = zeros(n, 1);
maxIt = 5000;
tol = 1e-12; % ensures that the methods do not converge

% 2. Loop through condition numbers. Then plot RK and CK
figure;
hold on;
colors = colororder; % set colors
legend_names = [];
% Add CK and RK to legend and allocate space
legend_names(num_cond + 1) = plot(0, 0, '-k', 'LineWidth', 2, 'DisplayName', 'Cyclic (CK)');
legend_names(num_cond + 2) = plot(0, 0, '--k', 'LineWidth', 2, 'DisplayName', 'Randomized (RK)');

for c = 1:num_cond
    % Create matrix A from singular values
    svec = logspace(log10(conditions(c)), 0, n); % using logspace to get realistic decay in singular values
    sigma = diag(svec);
    sigma = [sigma; zeros(m-n,n)];
    [U, ~] = qr(randn(m, m)); % Construct random orthogonal U
    [V, ~] = qr(randn(n, n)); % Construct random orthogonal V
    A = U * sigma * V'; % Construct A

    condition_num = cond(A);
    fprintf('Condition number of the matrix is %.2f\n' , condition_num) % Check conditioning

    b = A * x_true;
    [x1, itCount1, residualVec1, errorVec1] = myKaczmarz(A, b, x0, maxIt, tol, x_true);
    [x2, itCount2, residualVec2, errorVec2] = myRK(A, b, x0, maxIt, tol, x_true);
    
    % plot RK and Cyclic Kaczmarz
    legend_names(c) = plot(1:itCount1, errorVec1, Color=colors(c,:), LineWidth=2, DisplayName=sprintf('\\kappa(A) = %g', conditions(c)));
    plot(1:itCount2, errorVec2, '--', Color=colors(c,:), LineWidth=2, DisplayName=sprintf('RK (Cond = %g)', conditions(c)))
end


hold off
set(gca, 'FontSize', 12, 'LineWidth', 1);

% Sets Y axis to log scale
%set(gca, 'FontSize', 12, 'LineWidth', 1, 'YScale', 'log');

xlabel("Iteration Count", 'FontSize', 12)
ylabel("Approximation Error", 'FontSize', 12)
title("Matrix Conditioning on CK and RK", 'FontSize', 16)
legend(legend_names, 'FontSize', 12);
grid on