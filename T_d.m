clc; clear all; close all;

% Engagement Parameters
params.V = 300;
params.XT = 10^4;
params.YT = 0;
params.N = 3;

T_d_values = [36, 39, 42, 45];

% Initial conditions
R0 = 10000;
theta0 = 0;
alpha0 = deg2rad(30);

x0 = [R0; theta0; alpha0];

% Integration settings
Tf = 100;
tspan = [0 Tf];
options = odeset('RelTol', 1e-9,'AbsTol', 1e-10,'Events', @Interception);

% Numerical integration
trajectories = cell(length(T_d_values), 1);
headings = cell(length(T_d_values), 1);
impact_times = zeros(length(T_d_values), 1);
T_go = zeros(length(T_d_values), 1);
T_go_estimate = zeros(length(T_d_values), 1);
Impact_Time_Error = zeros(length(T_d_values), 1);

for i = 1:length(T_d_values)
    params.T_d = T_d_values(i);

    [t, x, te, xe] = ode45(@(t,x) ITCG(t,x,params), tspan, x0, options);

    % Output states
    R = x(:,1);
    theta = x(:,2);
    Heading = x(:,3);

    % Trajectories
    trajectories{i} = [t, params.XT - R.*cos(theta), params.YT - R.*sin(theta)];

    % Heading Angle variation
    headings{i} = [t, rad2deg(Heading)];

    % Impact times
    impact_times(i) = te;

    % Required Performance Parameters
    T_go = params.T_d - t;

    T_go_estimate = (1 + (Heading - theta).^2 / 10) .* (R / params.V);

    Impact_Time_Error = T_go - T_go_estimate;
    
end

% Plots
setPlotDefaults
figure('Name','Trajectories');
hold on; 
colors = lines(length(T_d_values));
legend_entries = cell(length(T_d_values), 1);

for i = 1:length(T_d_values)
    results = trajectories{i};
    plot(results(:,2), results(:,3), 'Color', colors(i,:));
    % legend_entries{i} = sprintf('$T_{d} = %.2f$ s (Impact: %.2f s)', T_d_values(i), impact_times(i));
    legend_entries{i} = sprintf('Impact: %.2f s', impact_times(i));
end

plot(params.XT, params.YT, 'kp', 'MarkerSize', 10, 'MarkerFaceColor', 'y', 'DisplayName', 'Target');
title('Trajectories for Different Impact Times');
xlabel('Downrange $X$ $(m)$'); ylabel('Crossrange $Y$ $(m)$');
legend([legend_entries; {'Target'}]);
xlim([0 10000]); ylim([0 5000]);
hold off;


figure('Name','Headings');
hold on;
colors = lines(length(T_d_values));
legend_entries = cell(length(T_d_values), 1);

for i = 1:length(T_d_values)
    results = headings{i};
    plot(results(:,1), results(:,2), 'Color', colors(i,:));
    legend_entries{i} = sprintf('$T_{d} = %.2f s$', T_d_values(i));
end

title('Heading Variation for Different $T_{d}$');
xlabel('Time $(s)$'); ylabel('$\alpha_{M}$ (Deg.)');
hold off;
legend(legend_entries);
