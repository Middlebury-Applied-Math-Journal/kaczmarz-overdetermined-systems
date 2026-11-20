%% Experiment 2: Conditioning
clear all
% 1. Create a ill-conditioned matrices of varying magnitude

rng (1);
% Establish dimensions of matrix A
m = 150;
n = 30;
num_cluster = [3, 5, 50, 150]; % establish number of direction clusters that is a multiple of the rows
num_cond = length(num_cluster); % number of matricies we are producing

% Initialize 3D matrix to store all ill-conditioned matricies and vector to
% store condition numbers
A_store = zeros(m, n, num_cond);
cond_store = zeros(1, num_cond);

% Create an ill conditioned matrix with groups of parallel rows
for c = 1:num_cond
    rows_per_cluster = floor(m/num_cluster(c)); 
    A_ill = zeros(m, n); % initilize matrix
    i = 1; % index counter
    for k = 1:num_cluster(c)
        direction_vector = randn(1, n); % establishes direction for cluster
      for p = 1:rows_per_cluster
           A_ill(i, :) = direction_vector + .001 * randn(1, n); % fill in rows with direction vector with small perturbations
          i = i + 1;
      end
    end
    % Store matrix and condition numbers
    A_store(:, :, c) = A_ill;
    cond_store(c) = cond(A_ill);
end
cond_store % Check conditioning

% 2. Test method variations across conditions
% Initialize parameters
x_true = randn(n, 1);
b = A_ill * x_true;
x0 = zeros(n, 1);
maxIt = 5000;
tol = 10^(-3); % tolerance of 10^(-4) leads to error floor


[x1, itCount1, residualVec1] = myRK(A_store(:, :, 1), b, x0, maxIt, tol);
[x2, itCount2, residualVec2] = myRK(A_store(:, :, 2), b, x0, maxIt, tol);
[x3, itCount3, residualVec3] = myRK(A_store(:, :, 3), b, x0, maxIt, tol);
[x4, itCount4, residualVec4] = myRK(A_store(:, :, 4), b, x0, maxIt, tol);


figure
hold on
plot(1:itCount1, residualVec1, LineWidth=2)
plot(1:itCount2, residualVec2, LineWidth=2)
plot(1:itCount3, residualVec3, LineWidth=2)
plot(1:itCount4, residualVec4, LineWidth=2)
hold off
xlabel("Iteration Count")
ylabel("Relative Residual")
title("Classical Kaczmarz across various Conditions")
legend('Classical Kaczmarz', 'RK', 'SRK', 'SRKWOR')
grid on