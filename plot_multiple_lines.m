% MATLAB script to plot multiple lines and save to a file with random name
% Define the x-axis values
x = linspace(0, 2*pi, 1000);

% Calculate multiple function values
y1 = sin(x);
y2 = cos(x);
y3 = sin(x).*cos(x);
y4 = sin(2*x);

% Create the plot
figure;
plot(x, y1, 'r-', 'LineWidth', 2, 'DisplayName', 'sin(x)');
hold on;
plot(x, y2, 'b--', 'LineWidth', 2, 'DisplayName', 'cos(x)');
plot(x, y3, 'g-.', 'LineWidth', 2, 'DisplayName', 'sin(x)*cos(x)');
plot(x, y4, 'm:', 'LineWidth', 2, 'DisplayName', 'sin(2x)');

title('Multiple Lines Plot');
xlabel('x (radians)');
ylabel('Function values');
legend();
grid on;

% Generate a random filename
random_name = [char(randi([65, 90], 1, 10)), '.png'];

% Save the figure with the random name
saveas(gcf, random_name);

fprintf('Plot saved as %s\n', random_name);