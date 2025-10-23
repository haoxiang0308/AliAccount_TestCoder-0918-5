% MATLAB script to plot a sine wave
% Generate x values from 0 to 4π with small increments
x = 0:0.01:4*pi;

% Calculate corresponding y values (sine of x)
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add title and labels
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');

% Add grid for better visualization
grid on;

% Set axis limits to show the full wave clearly
xlim([0 4*pi]);
ylim([-1.1 1.1]);

% Add horizontal line at y=0 for reference
hold on;
plot([0 4*pi], [0 0], 'k--', 'LineWidth', 0.5);
hold off;

% Display the plot
disp('Sine wave plot created successfully!');