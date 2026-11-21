function [x, itCount, residualVec, errorVec] = mySRKWOR(A, b, x0, maxIt, tol, x_true)
% 
% [x, itCount, residualVec] = mySRKWOR(A, b, x0, maxIt, tol)
%
% This function approximates the solution to Ax = b using the Simple 
% Randomized Kaczmarz without replacement. Compared to the classical 
% Kaczmarz method, this variation ensures that every row gets visited 
% before repeating its cycle. This method shuffles once during 
% preprocessing, then uses two-fold indexing
%
% Inputs:
% A = m-by-n matrix
% b = m-by-1 vector
% x0 = n-by-1 initial guess
% maxIt = maximum number of iterations preformed by the algorithm
% tol = relative residual tolerance for stopping the algorithm
% x_true = n-by-1 true solution
%
% Outputs:
% x = n-by-1 approximate solution to Ax = b
% itCount = number of iterations preformed
% residualVec = iterations-by-1 vector of the relative residual in each 
% iteration
% errorVec = iterations-by-1 vector of the true error in each iteration


[m, n] = size(A);

% Initialize variables x and residualVec
x = x0;
itCount = 0;
residualVec = zeros(maxIt, 1);
errorVec = zeros(maxIt, 1);

% Calculate the norm of matrix A as these will be used repeatedly
aNormSq = sum(abs(A).^2, 2);

% Create a vector of shuffled rows;
shuffle = randperm(m);

% Begin cycle of Kazmarz iterations
for k = 1:maxIt
    i_shuffle = mod(k-1, m) + 1; % index through order in the shuffle vector
    i = shuffle(i_shuffle); % use corresponding row for update
    row = A(i,:);
    x = x + ((b(i) - row * x) / (aNormSq(i)) * row'); % update approximation
    
    itCount = k;
    residualVec(k) = norm(A*x - b) / max(norm(b), 1); % track the relative residual
    errorVec(k) = norm(x - x_true); % track true error

    % Check for convergence
    if residualVec(k) <= tol
        break
    end
end

% Remove unused elements/rows of the residual vector and error vector
residualVec = residualVec(1:itCount);
errorVec = errorVec(1:itCount);