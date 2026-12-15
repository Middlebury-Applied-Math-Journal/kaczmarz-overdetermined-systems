%% Experiment 4: Noise effect on Error
% Test how adding noise leads to a convergence to an error floor.
% Compares three different noise levels.

clear all

rng (1);
% Establish inputs
m = 500;
n = 100;
density = .1; % determines how sparse our matrix should be
maxIt = 3000;
tol = 1e-12; % ensures that the methods do not converge

% List the desired noise levels to test
etaList = [0.3, 0.1, 0.01];
num_eta = length(etaList);

% Initialize parameters
A = sprand(m, n, density);
x_true = randn(n, 1);
b = A * x_true;
x0 = zeros(n, 1);

% Plot graph
figure
hold on

for i = 1:num_eta
    % Add noise to system
    eta = etaList(i);
    sigma = (eta * norm(b)) / sqrt(m);
    e = sigma * randn(m, 1);
    b_error = b + e;

    % Run myKaczmarz
    [x, itCount, residualVec, errorVec] = myKaczmarz(A, b_error, x0, maxIt, tol, x_true);

    % Let's plot the squared error of myKaczmarz
    plot(1:itCount, errorVec, 'LineWidth', 2.5, 'DisplayName', sprintf('\\eta = %.2f', eta))
    
end
hold off
xlabel("Iteration Count", 'FontSize', 16)
ylabel("Approximation Error", 'FontSize', 16)
set(gca, 'FontSize', 12, 'LineWidth', 1);
title("CK Approximation Error with Various Noise Levels", 'FontSize', 16)
legend('FontSize', 12)
grid on
%% Error experiment but for RK

% Plot graph
figure
hold on

for i = 1:num_eta
    % Add noise to system
    eta = etaList(i);
    sigma = (eta * norm(b)) / sqrt(m);
    e = sigma * randn(m, 1);
    b_error = b + e;

    % Run myKaczmarz
    [x, itCount, residualVec, errorVec] = myRK(A, b_error, x0, maxIt, tol, x_true);

    % Let's plot the squared error of myKaczmarz
    plot(1:itCount, errorVec, 'LineWidth', 2.5, 'DisplayName', sprintf('\\eta = %.2f', eta))
    
end
hold off
xlabel("Iteration Count", 'FontSize', 16)
ylabel("Approximation Error", 'FontSize', 16)
set(gca, 'FontSize', 12, 'LineWidth', 1);
title("RK Approximation Error with Various Noise Levels", 'FontSize', 16)
legend('FontSize', 12)
grid on
