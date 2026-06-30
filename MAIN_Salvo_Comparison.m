% Compares ITCG and PNG for salvo attack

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
    missiles(i).t_ITCG = t;
    missiles(i).X_ITCG = x(:,1);
    missiles(i).Y_ITCG = x(:,2);
    missiles(i).alpha_ITCG = x(:,3);
    missiles(i).a_ITCG = x(:,4);
    missiles(i).impact_time_ITCG = te;
end

% Numerical Integration
for i = 1:length(missiles)

    % Initial condition
    x0 = [missiles(i).X0; missiles(i).Y0; missiles(i).alpha0; 0];
    
    % ODE Solver
    [t,y,te,xe] = ode45(@(t, y) Salvo_PNG(t, y, target, params), tspan, x0, options);

    % Store and plot new states
    missiles(i).t_PNG = t;
    missiles(i).X_PNG = y(:,1);
    missiles(i).Y_PNG = y(:,2);
    missiles(i).alpha_PNG = y(:,3);
    missiles(i).a_PNG = y(:,4);
    missiles(i).impact_time_PNG = te;
end

%% Plots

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
target_plot = plot(target.XT, target.YT, 'kp', 'MarkerSize', 25, 'MarkerFaceColor', 'y');

% Initialize plots for all missiles
for i = 1:length(missiles)

    % Initial Missile Locations
    missiles(i).Initial_mark = plot(missiles(i).X_ITCG(1), missiles(i).Y_ITCG(1),  'o', 'MarkerSize', 10, 'MarkerFaceColor', missiles(i).color, 'MarkerEdgeColor', 'k');
    missiles(i).Name_tag = text(missiles(i).X_ITCG(1) - 1200, missiles(i).Y_ITCG(1) - 1200, sprintf('%s' ,missiles(i).name), 'FontSize', 18);

    % ITCG Missile Trajectories
    missiles(i).trajectory_plot_ITCG = plot(missiles(i).X_ITCG, missiles(i).Y_ITCG, '-', 'Color', missiles(i).color);

    % % ITCG Time-to-go text
    % ITCG_txt = sprintf('%s\n$T_{go} = %.2f$ s', missiles(i).name, missiles(i).impact_time_ITCG);
    % missiles(i).time_text_ITCG = text(missiles(i).X_ITCG(1) - 1200, missiles(i).Y_ITCG(1) - 1500, ITCG_txt, 'FontSize', 15);

    % PNG Missile Trajectories
    missiles(i).trajectory_plot_PNG = plot(missiles(i).X_PNG, missiles(i).Y_PNG, ':', 'Color', missiles(i).color);   
    
    % % PNG Time-to-go text
    % PNG_txt = sprintf('%s\n$T_{go} = %.2f$ s', missiles(i).name, missiles(i).impact_time_PNG);
    % missiles(i).time_text_PNG = text(missiles(i).X_PNG(1) - 1200, missiles(i).Y_PNG(1) - 1500, PNG_txt, 'FontSize', 15);

    % Legend for combined plot
    h_itcg = plot(nan, nan, '-', 'Color', 'k', 'LineWidth', 2.5, 'DisplayName', 'ITCG');
    h_png  = plot(nan, nan, ':', 'Color', 'k', 'LineWidth', 2.5, 'DisplayName', 'PNG');
    legend([h_itcg, h_png]);

end
xlabel('X $(m)$'); ylabel('Y $(m)$');
% title('Salvo Attack Trajectories using ITCG');
% title('Salvo Attack Trajectories using PNG');
title('Comparison of PNG \& ITCG');

% % Engagement Geometry Plot
% figure('Name','Engagement');
% hold on;
% plot(missiles(1).X_ITCG, missiles(1).Y_ITCG, '-', 'LineWidth', 1.5);
% plot(missiles(1).X_PNG,  missiles(1).Y_PNG,  ':', 'LineWidth', 1.5);
% hold off;
% title('Engagement Geometry');
% xlabel('Downrange $X$ (m)');
% ylabel('Crossrange $Y$ (m)');
% legend('ITCG', 'PNG');
% axis equal;

% % Heading angles
% figure('Name','Heading angles');
% hold on;
% for i = 1:length(missiles)
%     alpha_deg = rad2deg(missiles(i).alpha);
%     plot(missiles(i).t, alpha_deg, 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
% end
% xlabel('Time $(s)$'); ylabel('$\alpha_{M}$ (deg.)');
% title('Heading Angle Evolution');
% legend();

% % Latax
% figure('Name', 'Latax')
% hold on;
% for i = 3:3  % only for missile 3
%     plot(missiles(i).t_ITCG, missiles(i).a_ITCG, 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
%     plot(missiles(i).t_PNG, missiles(i).a_PNG, 'Color', 'r');
% end
% xlabel('Time $(s)$'); ylabel('$a_{M}$ $(\frac{m}{s^2})$');
% title('Latax Evolution');
% legend();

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
    x_dot = [X_dot; Y_dot; alpha_dot; 0];
    x_dot(4) = a;
end

%% PNG Salvo attack function
function y_dot = Salvo_PNG(t, y, target, params)

    % States
    X = y(1);
    Y = y(2);
    alpha = y(3);

    R = norm([target.XT - X, target.YT - Y]);
    theta = atan2(target.YT - Y, target.XT - X);

    % LOS angle rate
    theta_dot = - params.V*sin(alpha - theta) / R;

    % ITCG Command
    a = params.N * params.V * theta_dot;

    % Heading rate
    alpha_dot = a / params.V;

    % State equation
    X_dot = params.V*cos(alpha);
    Y_dot = params.V*sin(alpha);
    y_dot = [X_dot; Y_dot; alpha_dot; 0];
    y_dot(4) = a;
end