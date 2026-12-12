%% Experiment 2: Row Selection for a Coherent Matrix
% Creates a coherent matrix and tests convergence of a system Ax=b between
% various Kaczmarz variation. This experiments demonstrates how
% randomization improves convergence speeds. 
% Note: Keep num_clusters > n to ensure matrix A stays overdetermined. 
clear all

rng (1);
% Establish inputs
m = 2000;
n = 300;
num_cluster = 500; % establish number of direction clusters that is a multiple of the rows
maxIt = 5000;
tol = 1e-12; % ensures that the methods do not converge

% 1. Create an coherent matrix with groups of parallel rows
rows_per_cluster = floor(m/num_cluster); 
A_coherent = zeros(m, n); % initilize matrix

i = 1; % index counter

for k = 1:num_cluster
    direction_vector = randn(1, n); % establishes direction for cluster
    for p = 1:rows_per_cluster
        A_coherent(i, :) = direction_vector + .001 * randn(1, n); % fill in rows with direction vector with small perturbations
        i = i + 1;
    end
end
condition = cond(A_coherent);
fprintf('Condition number of the matrix is %.2f\n' , condition) % Check conditioning

% 2. Test coherent matrix against Kaczmarz variations
% Initialize parameters
x_true = randn(n, 1);
b = A_coherent * x_true;
x0 = zeros(n, 1);

[x1, itCount1, residualVec1, errorVec1] = myKaczmarz(A_coherent, b, x0, maxIt, tol, x_true);
[x2, itCount2, residualVec2, errorVec2] = myRK(A_coherent, b, x0, maxIt, tol, x_true);
[x3, itCount3, residualVec3, errorVec3] = mySRK(A_coherent, b, x0, maxIt, tol, x_true);
[x4, itCount4, residualVec4, errorVec4] = mySRKWOR(A_coherent, b, x0, maxIt, tol, x_true);


figure
hold on
plot(1:itCount1, errorVec1, LineWidth=2)
plot(1:itCount2, errorVec2, LineWidth=2)
plot(1:itCount3, errorVec3, LineWidth=2)
plot(1:itCount4, errorVec4, LineWidth=2)


hold off
xlabel("Iteration Count", 'FontSize', 16)
ylabel("Approximation Error", 'FontSize', 16)
set(gca, 'FontSize', 12, 'LineWidth', 1);
title("Row Selection Convergence for a Coherent Matrix", 'FontSize', 16)
legend('CK', 'RK', 'SRK', 'SRKWOR', 'FontSize', 12)
grid on

