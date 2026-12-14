%% Experiment 1: Image Reconstruction
% We will reconstruct an image by reverse-engineering an overdetermined 
% sparse linear system and then using the myKaczmarz method. 
clear all

rng(1) % set our seed to 1
% Establish inputs
pixel = 32;
m = 3000;
n = pixel^2;
density = .50; % how sparse our matrix should be
maxIt = 1000;
tol = 1e-12; % ensures that the reconstruction does not converge

% 1. Set up Ax = b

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

% Plug in our inputs into myKaczmarz
[x, itCount, residualVec, errorVec] = myKaczmarz(A, b, x0, maxIt, tol, x_true);

imageApprox = reshape(x, [pixel,pixel]); % Reshape our vector back into an image format
imageInitial = reshape(x0, [pixel,pixel]);

% Reproduce images of various iterations
% Image after 0 iterations
figure;
imagesc(imageInitial)
colormap(gray)
axis image off;
title('Initial Image after 0 Iterations', 'FontSize', 16);

% Image after maxIt iterations
figure;
imagesc(imageApprox);
colormap(gray); axis image off;
title(sprintf('Reconstruction after %d Iterations', itCount), 'FontSize', 16);

% True image of the system
figure;
imagesc(imageTrue);
colormap(gray); axis image off;
title('True Image', 'FontSize', 16);

% Display final error
fprintf('Error: %f', errorVec(end));
