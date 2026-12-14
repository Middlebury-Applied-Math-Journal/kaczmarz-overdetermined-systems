%% Validation Test: 
% We test the four Kaczmarz variations for a test phantom image.
% We perform this test to ensure proper convergence to a known, true
% solution by tracking error and residual. 

clear all

rng(1) % set our seed to 1
% Establish inputs
pixel = 16;
m = 500;
n = pixel^2;
density = .50; % how sparse our matrix should be
maxIt = 5000;
tol = 1e-2; % ensures quick convergence

% Set up Ax = b

% Load in the Modified Shepp–Logan test image as our solution
imageTrue = phantom('Modified Shepp-Logan', pixel);
%imagesc(x_true)
%colormap(gray)
x_true = imageTrue(:); % turns the matrix into a solution vector. 

% Generate a random A matrix and calculate the respective b vector
A = sprand(m, n, density);
b = A*x_true;
% Set our initial guess, max iterations, and tolerance
x0 = zeros(n, 1);

% Plug in our inputs into Kaczmarz variations
[x1, itCount1, residualVec1, errorVec1] = myKaczmarz(A, b, x0, maxIt, tol, x_true);
[x2, itCount2, residualVec2, errorVec2] = myRK(A, b, x0, maxIt, tol, x_true);
[x3, itCount3, residualVec3, errorVec3] = mySRK(A, b, x0, maxIt, tol, x_true);
[x4, itCount4, residualVec4, errorVec4] = mySRKWOR(A, b, x0, maxIt, tol, x_true);


% Print results
methods = {'CK', 'RK', 'SRK', 'SRKWOR'};
iterations = [itCount1; itCount2; itCount3; itCount4];
residuals = [residualVec1(end); residualVec2(end); residualVec3(end); residualVec4(end)];
errors = [errorVec1(end); errorVec2(end); errorVec3(end); errorVec4(end);];
converges = iterations < maxIt;

for k = 1:4
    if converges(k)
        status = 'converged';
    else
        status = 'did NOT converge';
    end
    fprintf('%s %s in %d iterations with a final residual of %.2e and error of %.2e\n', ...
        methods{k}, status, iterations(k), residuals(k), errors(k));
end

%% Generate the image reconstruction of each method
% Demonstrate a proof of concept for image reconstruction using the
% Kaczmarz method

% reshape approximation vectors
imageApprox1 = reshape(x1, [pixel,pixel]);
imageApprox2 = reshape(x2, [pixel,pixel]);
imageApprox3 = reshape(x3, [pixel,pixel]);
imageApprox4 = reshape(x4, [pixel,pixel]);
imageInitial = reshape(x0, [pixel,pixel]);

% Plot all figures
figure('Position', [0, 0, 1500, 300]); % wide frame

% Cyclic Kaczmarz Image
nexttile;
imagesc(imageApprox1);
colormap(gray); axis image off;
title(sprintf('CK after %d Iterations', itCount1), 'FontSize', 16);

% Randomized Kaczmarz Image
nexttile;
imagesc(imageApprox2);
colormap(gray); axis image off;
title(sprintf('RK after %d Iterations', itCount2), 'FontSize', 16);

% SRK Image
nexttile;
imagesc(imageApprox3);
colormap(gray); axis image off;
title(sprintf('SRK after %d Iterations', itCount3), 'FontSize', 16);

% SRKWOR Image
nexttile;
imagesc(imageApprox4);
colormap(gray); axis image off;
title(sprintf('SRKWOR after %d Iterations', itCount4), 'FontSize', 16);

% True image of the system
nexttile;
imagesc(imageTrue);
colormap(gray); axis image off;
title('True Image', 'FontSize', 16);
