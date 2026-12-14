%% Hyperplane Geometry Image

% Recreate image of a Classical Kaczmarz covergence. Demonstrates
% projections onto hyperplane. 
clear all;

% Define overdetermined 4x2 system intersecting at x* = [4; 4]
A = [0.5, -1;
     3.0, -1;
     3.0,  1;
     0.5,  1];
x_true = [3; 3];
b = A * x_true;

% Run Classical Cyclic Kaczmarz for 10 iterations
x0 = [7; 2];
maxIt = 10;
x_path = zeros(2, maxIt + 1); % intialize tracking
x_path(:, 1) = x0;

% Initialize values that will be used in the Classical Kaczmarz method
[m, n] = size(A);
aNormSq = sum(abs(A).^2, 2);

x = x0;
for k = 1:maxIt
    i = mod(k-1, m) + 1; % ensures that we cycle through rows between 1-m
    row = A(i,:);
    x = x + ((b(i) - row * x) / (aNormSq(i)) * row'); % update approximation
    x_path(:, k+1) = x; % add step into the path tracker
end

% Initialize x values
x_vals = linspace(0, 10, 300);

% Solve for respective y values for each hyperplane 
y1 = (b(1) - A(1, 1) * x_vals) / A(1, 2);
y2 = (b(2) - A(2, 1) * x_vals) / A(2, 2);
y3 = (b(3) - A(3, 1) * x_vals) / A(3, 2);
y4 = (b(4) - A(4, 1) * x_vals) / A(4, 2);

% Plot hyperplanes
figure;
hold on; 
plot(x_vals, y1, 'Color', 'c', 'LineWidth', 1.6);
plot(x_vals, y2, 'Color', 'g', 'LineWidth', 1.6);
plot(x_vals, y3, 'Color', 'b', 'LineWidth', 1.6);
plot(x_vals, y4, 'Color', 'm', 'LineWidth', 1.6);

% Plot projection path
plot(x_path(1, :), x_path(2, :), '--k', 'LineWidth', 1.2, 'HandleVisibility', 'off');

% Plot initial guess, x_k, and true solution
plot(x0(1), x0(2), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 9);
plot(x_path(1, 2:end), x_path(2, 2:end), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 7.5);
plot(x_true(1), x_true(2), 'kp', 'MarkerFaceColor', 'y', 'MarkerSize', 20);

% Formatting
xlim([0 8]); ylim([0 8]);
xlabel('x_1', 'FontSize', 16);
ylabel('x_2', 'FontSize', 16);
set(gca, 'FontSize', 12, 'LineWidth', 1);
legend('\langleA_1, x\rangle = b_1', ...
    '\langleA_2, x\rangle = b_2', ...
    '\langleA_3, x\rangle = b_3', ...
    '\langleA_4, x\rangle = b_4', ...
    'x^{(0)}', 'x^{(k)}', 'x^*', ...
    'Location', 'northeast', 'FontSize', 12);
grid on; 
title("Geometric Convergence of a Non-Coherent System", 'FontSize', 16)