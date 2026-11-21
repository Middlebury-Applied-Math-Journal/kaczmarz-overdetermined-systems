%% Experiment 5: Noise effect on Error
% Test how adding noise leads to a convergence to an error floor
clear all

rng (1);
% Establish inputs
m = 500;
n = 100;
density = .1; % determines how sparse our matrix should be
maxIt = 2000;
tol = 0.005;
eta = 0.2;

% Initialize parameters
A = sprand(m, n, density);
x_true = randn(n, 1);
b = A * x_true;
x0 = zeros(n, 1);

% Add noise
sigma = (eta * norm(b)) / sqrt(m);
e = sigma * randn(m, 1);
b_error = b + e;

%. Run myKaczmarz and myRK method
[x1, itCount1, residualVec1, errorVec1] = myKaczmarz(A, b_error, x0, maxIt, tol, x_true);
[x2, itCount2, residualVec2, errorVec2] = myRK(A, b_error, x0, maxIt, tol, x_true);

% Let's plot the squared error of myKaczmarz
figure
plot(1:itCount1, errorVec1)
xlabel("Iteration Count")
ylabel("Squared Error")
title("CK Approximation Error in Presence of Noise")
grid on

% Let's plot the relative residual of the algorithm
figure
plot(1:itCount1, errorVec1)
xlabel("Iteration Count")
ylabel("Relative Residual")
title("CK Relative Residual in Presence of Noise")
grid on

% Let's plot the squared error of the algorithm
figure
plot(1:itCount2, errorVec2)
xlabel("Iteration Count")
ylabel("Squared Error")
title("RK Squared Error in Presence of Noise")
grid on
