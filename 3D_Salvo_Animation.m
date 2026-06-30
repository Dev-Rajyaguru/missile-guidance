clc; clear all; close all;

% Salvo Parameters
target = struct('XT', 0, 'YT', 0, 'ZT', 0, 'name', 'Ship');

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
    'Z0', num2cell([0, 0, 0, 0]), ...
    'alpha0', num2cell(deg2rad([45, 45, 45, 45])), ...
    'color', {[0.00, 0.45, 0.74], [0.85, 0.33, 0.10], [0.47, 0.67, 0.19], [0.49, 0.18, 0.56]}, ...
    'name', {'Missile 1', 'Missile 2', 'Missile 3', 'Missile 4'});

% Engagement Parameters
params.V = 300;
params.N = 3;
params.T_d = 42;

% Integration settings
Tf = params.T_d;
tspan = [0 Tf];
options = odeset('RelTol', 1e-9, 'AbsTol', 1e-9, 'Events',@(t, x) SalvoIntercept(t, x, target));

% Slopes
for i = 1:length(missiles)
    dx = missiles(i).X0 - target.XT;
    dy = missiles(i).Y0 - target.YT;
    missiles(i).m = dy/dx;
end


for i = 1:2

    % Initial condition
    x0 = [missiles(i).X0; missiles(i).Z0; missiles(i).alpha0];
    
    % ODE Solver
    [t, x] = ode45(@(t, x) Salvo_ITCG(t, x, target, params), tspan, x0, options);

    % Store and plot new states
    missiles(i).t = t;
    missiles(i).X = x(:,1);
    missiles(i).Z = x(:,2);
    missiles(i).alpha = x(:,3);
    missiles(i).Y = missiles(i).m*x(:,1);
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

target_plot = plot3(target.XT, target.YT, target.ZT, 'kp', 'MarkerSize', 20, 'MarkerFaceColor', 'y');

% Initialize plots for all missiles
for i = 1:2

    % Initial Missile Locations
    missiles(i).Initial_mark = plot3(missiles(i).X0, missiles(i).Y0, missiles(i).Z0,  '^', 'MarkerSize', 10, 'MarkerFaceColor', missiles(i).color, 'MarkerEdgeColor', 'k');

    % Missile-to-target LOS
    missiles(i).LOS = plot3(missiles(i).X, missiles(i).Y, zeros(size(missiles(i).X)), '--', 'Color', missiles(i).color, 'LineWidth', 1.5);

    % Missile Trajectories
    missiles(i).trajectory_plot = plot3(nan, nan, nan, '-', 'Color', missiles(i).color);

    % Missile Heads
    missiles(i).missile_plot = plot3(nan, nan, nan, 'o', 'MarkerSize', 8, 'MarkerFaceColor', missiles(i).color, 'MarkerEdgeColor', 'k');

    % Missiles Text
    M_txt = sprintf('%s', missiles(i).name);
    missiles(i).text = text(missiles(i).X0 + 600, missiles(i).Y0 + 2500, missiles(i).Z0, M_txt, 'FontSize', 16);

    T_txt = sprintf('%s', target.name);
    target.text = text(target.XT + 600, target.YT - 3000, target.ZT, T_txt, 'FontSize', 16);
end
xlabel('Downrange $(m)$'); ylabel('Crossrange $(m)$'); zlabel('Altitude $(m)$')
title('Salvo Attack Trajectories in 3D');
% view(72.0686540880503, 18.6160545771799);
view(163.808284547506, 12.2925908900291);

% Add axes at origin
axisLength = 2000;
% X-axis (red)
quiver3(0, 0, 0, axisLength, 0, 0, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5);
text(axisLength*1.1, 0, 0, 'X', 'Color', 'r', 'FontSize', 12);
% Y-axis (green)
quiver3(0, 0, 0, 0, axisLength, 0, 'g', 'LineWidth', 2, 'MaxHeadSize', 0.5);
text(0, axisLength*1.1, 0, 'Y', 'Color', 'g', 'FontSize', 12);
% Z-axis (blue)
quiver3(0, 0, 0, 0, 0, axisLength, 'b', 'LineWidth', 2, 'MaxHeadSize', 0.5);
text(0, 0, axisLength*1.1, 'Z', 'Color', 'b', 'FontSize', 12);

% Set axis limits based on missile positions
all_x = [target.XT, [missiles.X0]];
all_y = [target.YT, [missiles.Y0]];
padding_x = 2000;
padding_y = 5000;
xlim([min(all_x)-padding_x, max(all_x)+padding_x]);
ylim([min(all_y)-padding_y, max(all_y)+padding_y]);
zlim([0, 5000]);

drawnow;

disp('Click "Start Animation" button to begin...');
uiwait(fig);  % Waits until button is pressed

% Animation
frame_rate = 30;

% Determine max simulation time based on missile data
% t_end = max(cellfun(@(t) t(end), {missiles.t}));
for i = 1:2
    t_end = max(missiles(i).t(end));
end
t_animation = linspace(0, t_end, round(frame_rate * t_end));

for k = 1:length(t_animation)
    current_time = t_animation(k);

    for i = 1:2
        [~, idx] = min(abs(missiles(i).t - current_time));

        % Update trajectory plot
        set(missiles(i).trajectory_plot, 'XData', missiles(i).X(1:idx), 'YData', missiles(i).Y(1:idx), 'ZData', missiles(i).Z(1:idx));

        % Update missile plot (its current position marker)
        set(missiles(i).missile_plot, 'XData', missiles(i).X(idx), 'YData', missiles(i).Y(idx), 'ZData', missiles(i).Z(idx));
    end

    drawnow;
    pause(0.01);
end

%% ITCG Salvo attack function
function x_dot = Salvo_ITCG(t, x, target, params)

    % States
    X = x(1);
    Y = x(2);
    alpha = x(3);

    R = norm([target.XT - X, target.YT - Y]);
    theta = atan2(target.YT - Y, target.XT - X);

    % LOS angle rate
    theta_dot = - params.V*sin(alpha - theta) / R;
    
    % Actual Time-to-go
    T_go = params.T_d - t;

    % Estimated time-to-go
    T_go_hat = (1 + (alpha - theta)^2 / 10)*(R / params.V);
    
    % Time-to-go error
    e_T = T_go - T_go_hat;

    % ITCG Command
    term = 240 * params.V^5 / ((params.N * params.V * theta_dot)^2 * R^3);
    sqrt_arg = 1 + term * e_T;
    sqrt_arg = max(sqrt_arg, 0);
    a = params.N * params.V * theta_dot * (1.5 - 0.5 * sqrt(sqrt_arg));

    % Heading rate
    alpha_dot = a / params.V;

    % State equation
    X_dot = params.V*cos(alpha);
    Y_dot = params.V*sin(alpha);
    x_dot = [X_dot; Y_dot; alpha_dot];
end

%% Interception for salvo
function [value, isterminal, direction] = SalvoIntercept(t, x, target)
    
    % States
    X = x(1);
    Y = x(2);

    % Intercept Condition : Range-to-go < 0.4 m
    R = norm([target.XT - X, target.YT - Y]);

    value = R - 1;
    isterminal = 1;
    direction = -1;
end