%% Experiment 3: Random Variations solving systems with Variable Matrices
% In this experiment, we will test the Classical and various Randomized
% Kaczmarz methods. Our system will have a variable matrix that is well
% conditioned. We will test both iteration count and computation time. 
clear all

rng (1);
% Establish inputs
m = 5000;
n = 1000;
density = .1; % determines how sparse our matrix should be
maxIt = 20000;
tol = 0.005;
numSims = 3;

% 1. Create a variable matrix
% Create a variable matrix with independent random rows
A_variable = sprand(m, n, density);

% Condition number check of the matrix
svMax = svds(A_variable, 1, 'largest');
svMin = svds(A_variable, 1, 'smallest');
condition = svMax/svMin;
fprintf('Condition number of the matrix is %.2f\n' , condition) % Check conditioning


% 2. Test variable matrix against Randomized variations
% Initialize parameters
x_true = randn(n, 1);
b = A_variable * x_true;
x0 = zeros(n, 1);

% Initlize tracker vectors
times = zeros(numSims, 4);
iterations = zeros(numSims, 4);

% 2. Simulate each method

for i = 1:numSims
    rng(i); % change randomization for each simulation
    % myKaczmarz
    tic;
    [x1, itCount1, residualVec1] = myKaczmarz(A_variable, b, x0, maxIt, tol);
    times(i, 1) = toc;
    iterations(i, 1) = itCount1;
    
    % myRK
    tic;
    [x2, itCount2, residualVec2] = myRK(A_variable, b, x0, maxIt, tol);
    times(i, 2) = toc;
    iterations(i, 2) = itCount2;
    
    % mySRK
    tic;
    [x3, itCount3, residualVec3] = mySRK(A_variable, b, x0, maxIt, tol);
    times(i, 3) = toc;
    iterations(i, 3) = itCount3;
    
    % mySRKWOR
    tic;
    [x4, itCount4, residualVec4] = mySRKWOR(A_variable, b, x0, maxIt, tol);
    times(i, 4) = toc;
    iterations(i, 4) = itCount4;
end

% Print results
methods = {'CK', 'RK', 'SRK', 'SRKWOR'};
avgTimes = mean(times);
avgIterations = mean(iterations);

for k = 1:4
    fprintf('The method %s converged in an average of %.1f iterations and %.4f seconds\n', methods{k}, avgIterations(k), avgTimes(k));
end