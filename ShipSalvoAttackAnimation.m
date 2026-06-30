% Main animation file

clc; clear all; close all;

% Salvo Parameters
target = struct('XT', 0, 'YT', 0);

colors = {
    [0.00, 0.45, 0.74];  % Blue
    [0.85, 0.33, 0.10];  % Orange
    [0.47, 0.67, 0.19];  % Green
    [0.49, 0.18, 0.56];  % Purple
};

% Proper struct array initialization
missiles = struct(...
    'X0', num2cell([-9093, -6364, -2070, 4750]), ...
    'Y0', num2cell([5250, -6364, -7727, -8227]), ...
    'alpha0', num2cell(deg2rad([-5, 75, 105, 105])), ...
    'color', {[0.00, 0.45, 0.74], [0.85, 0.33, 0.10], [0.47, 0.67, 0.19], [0.49, 0.18, 0.56]}, ...
    'name', {'Missile 1', 'Missile 2', 'Missile 3', 'Missile 4'});

% Engagement Parameters
params.V = 300;
params.N = 3;
params.T_d = 37;

% Integration settings
Tf = params.T_d;
tspan = [0 Tf];
options = odeset('RelTol', 1e-8, 'AbsTol', 1e-8, 'Events', @(t, x) SalvoIntercept(t, x, target));

for i = 1:length(missiles)

    % Initial condition
    x0 = [missiles(i).X0; missiles(i).Y0; missiles(i).alpha0; 0];
    
    % ODE Solver
    [t,x,te,xe,ie] = ode45(@(t, x) Salvo_ITCG(t, x, target, params), tspan, x0, options);

    % Pre-allocate
    missiles(i).a = zeros(size(t));

    % Store and plot new states
    missiles(i).t = t;
    missiles(i).X = x(:,1);
    missiles(i).Y = x(:,2);
    missiles(i).alpha = x(:,3);
    missiles(i).a = x(:,4);
    missiles(i).impact_time = te;
end


% Plots

% Salvo attack trajectories
fig = figure('Name', 'Salvo Animation', 'NumberTitle', 'off'); % 'Color', 'w'
uicontrol('Style', 'pushbutton', ...
          'String', 'Start Animation', ...
          'FontSize', 14, ...
          'Position', [20 20 150 40], ...
          'Callback', 'uiresume(gcbf);');

hold on; axis equal; grid off;

% Collect all initial positions
X0_all = [missiles.X0];
Y0_all = [missiles.Y0];

% Compute min and max values
x_min = min(X0_all);
x_max = max(X0_all);
y_min = min(Y0_all);
y_max = max(Y0_all);

% Padding factor
x_pad = 0.2 * (x_max - x_min); %   20% padding
y_pad = 0.2 * (y_max - y_min); %   20% padding

% Apply axis limits with padding
xlim([x_min - x_pad, x_max + x_pad]);
ylim([y_min - y_pad, y_max + y_pad]);

% Load Ship Image
ship_img = imread('Ship.jpg');

% Image size in meters
ship_size = 3000;  % size in meters (adjust as needed)

% Image position
x_img = [target.XT - ship_size/2, target.XT + ship_size/2];
y_img = [target.YT - ship_size/2, target.YT + ship_size/2];
y_img = fliplr(y_img);

% Show Image
image('XData', x_img, 'YData', y_img, 'CData', ship_img);

% Initialize plots for all missiles
for i = 1:length(missiles)

    % Initial Missile Locations
    missiles(i).Initial_mark = plot(missiles(i).X(1), missiles(i).Y(1),  'o', 'MarkerSize', 10, 'MarkerFaceColor', missiles(i).color, 'MarkerEdgeColor', 'k');

    % Text near initial position
    text(missiles(i).X0 + 500, missiles(i).Y0 + 500, missiles(i).name, ...
    'VerticalAlignment', 'bottom', ...
    'HorizontalAlignment', 'right', ...
    'FontSize', 12);


    % Missile Trajectories
    missiles(i).trajectory_plot = plot(nan, nan, '-', 'Color', missiles(i).color);

    % Missile Heads
    missiles(i).missile_plot = plot(nan, nan, 'o', 'MarkerSize', 8, 'MarkerFaceColor', missiles(i).color, 'MarkerEdgeColor', 'k');

    % Running Time-to-go text
    % missiles(i).time_text = text(nan, nan, '', 'FontSize', 12);
end
xlabel('X $(m)$'); ylabel('Y $(m)$');
title('Salvo Attack Trajectories');
drawnow;  % Force full rendering before animation

disp('Click "Start Animation" button to begin...');
uiwait(fig);  % Waits until button is pressed

% Animation
frame_rate = 30;

% Determine max simulation time based on missile data
t_end = max(cellfun(@(t) t(end), {missiles.t}));
t_animation = linspace(0, t_end, round(frame_rate * t_end));

for k = 1:length(t_animation)
    current_time = t_animation(k);

    for i = 1:length(missiles)
        [~, idx] = min(abs(missiles(i).t - current_time));

        % Update trajectory plot
        set(missiles(i).trajectory_plot, 'XData', missiles(i).X(1:idx), 'YData', missiles(i).Y(1:idx));

        % Update missile plot (its current position marker)
        set(missiles(i).missile_plot, 'XData', missiles(i).X(idx), 'YData', missiles(i).Y(idx));

        % Update text box
        time_to_go = max(params.T_d - current_time, 0);
        % txt = sprintf('%s\n $T_{go} = %.1f$ s', missiles(i).name, time_to_go);
        % set(missiles(i).time_text, 'Position', [missiles(i).X(idx)+100, missiles(i).Y(idx)+300, 0], 'String', txt, 'FontSize', 12);
    end

    drawnow;
    pause(0.01);
end
