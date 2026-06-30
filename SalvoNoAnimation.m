clc; clearvars; close all;

% Salvo Parameters
target = struct('XT', 0, 'YT', 0);              % Target at origin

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
Tf = params.T_d*1.5;
tspan = [0 Tf];
options = odeset('RelTol', 1e-8, 'AbsTol', 1e-8, 'Events', @(t, x) SalvoIntercept(t, x, target));

% Numerical Integration
for i = 1:length(missiles)

    % Initial condition
    x0 = [missiles(i).X0; missiles(i).Y0; missiles(i).alpha0; 0];
    
    % ODE Solver
    [t,x,te,xe] = ode45(@(t, x) Salvo_ITCG(t, x, target, params), tspan, x0, options);

    % Store and plot new states
    missiles(i).t = t;
    missiles(i).X = x(:,1);
    missiles(i).Y = x(:,2);
    missiles(i).alpha = x(:,3);
    missiles(i).a = x(:,4);
    missiles(i).impact_time = te;
end

% Save all data for re-use
save('missile_data.mat', 'missiles', 'params', 'target');

%% Plots
setPlotDefaults

% Salvo attack trajectories
figure('Name','Salvo Attack');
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
x_pad = 0.3 * (x_max - x_min); %   20% padding
y_pad = 0.2 * (y_max - y_min); %   20% padding

% Apply axis limits with padding
xlim([x_min - x_pad, x_max + x_pad]);
ylim([y_min - y_pad, y_max + y_pad]);

% Target Location
target_plot = plot(target.XT, target.YT, 'kp', 'MarkerSize', 20, 'MarkerFaceColor', 'y');

% Initialize plots for all missiles
for i = 1:length(missiles)

    % Initial Missile Locations
    missiles(i).Initial_mark = plot(missiles(i).X(1), missiles(i).Y(1),  'o', 'MarkerSize', 10, 'MarkerFaceColor', missiles(i).color);

    % Missile Trajectories
    missiles(i).trajectory_plot = plot(missiles(i).X, missiles(i).Y, '-', 'Color', missiles(i).color);

    % Time-to-go text
    txt = sprintf('%s\n$T_{go} = %.3f$ s', missiles(i).name, missiles(i).impact_time);
    missiles(i).time_text = text(missiles(i).X(1) - 1000, missiles(i).Y(1) - 1500, txt, 'FontSize', 15);
end
xlabel('X $(m)$'); ylabel('Y $(m)$');
title('Salvo Attack Trajectories');

% Heading angles
figure('Name','Heading angles');
hold on;
for i = 1:length(missiles)
    alpha_deg = rad2deg(missiles(i).alpha);
    plot(missiles(i).t, alpha_deg, 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
end
xlabel('Time $(s)$'); ylabel('$\alpha_{M}$ (deg.)');
title('Heading Angle Evolution');
legend();

% Latax
figure('Name', 'Latax')
hold on;
for i = 1:length(missiles)
    plot(missiles(i).t, missiles(i).a, 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
end
xlabel('Time $(s)$'); ylabel('$a_{M}$ $(\frac{m}{s^2})$');
title('Latax Evolution');
legend();