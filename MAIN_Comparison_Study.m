clc; clear all; close all;

% Engagement Parameters
params.V = 300;
params.XT = 10^4;
params.YT = 0;
params.N = 3;
params.T_d = 40;

% Plot and Animation Handle
showPlots = 1;

% Initial conditions
R0 = 10000;
theta0 = 0;
alpha0 = deg2rad(30);

x0 = [R0; theta0; alpha0];

% Integration settings
Tf = 100;
tspan = [0 Tf];
options = odeset('RelTol', 1e-9,'AbsTol', 1e-10,'Events', @Interception);

%% ITCG

% Numerical integration
[t_ITCG, x, te_ITCG] = ode45(@(t,x) ITCG(t,x,params), tspan, x0, options);

% Check collision
if ~isempty(te_ITCG)
    disp(['ITCG Collision at t = ', num2str(te_ITCG), ' s']);
else
    disp('No collision occurred.');
end

% Output states
R_ITCG = x(:,1);
theta_ITCG = x(:,2);
Heading_ITCG = x(:,3);

% Missile position
X_ITCG = params.XT - R_ITCG.*cos(theta_ITCG);
Y_ITCG = params.YT - R_ITCG.*sin(theta_ITCG);

% Required Performance Parameters ITCG
T_go_ITCG = params.T_d - t_ITCG;

T_go_estimate_ITCG = (1 + (Heading_ITCG - theta_ITCG).^2 / 10) .* (R_ITCG / params.V);

Impact_Time_Error_ITCG = T_go_ITCG - T_go_estimate_ITCG;

x_dot = zeros(length(t_ITCG), 3);
for i = 1:length(t_ITCG)
    x_dot(i,:) = ITCG(t_ITCG(i), x(i,:)', params)';
end

alpha_dot_ITCG = x_dot(:,3);

% Acceleration
a_ITCG = params.V*alpha_dot_ITCG;

% LOS rate
theta_dot_ITCG = x_dot(:,2);


%% PNG

% Numerical integration
[t_PNG, y, te_PNG] = ode45(@(t,y) PNG(t,y,params), tspan, x0, options);

% Check collision
if ~isempty(te_PNG)
    disp(['PNG Collision at t = ', num2str(te_PNG), ' s']);
else
    disp('No collision occurred.');
end

% Output states
R_PNG = y(:,1);
theta_PNG = y(:,2);
Heading_PNG = y(:,3);

% Missile position
X_PNG = params.XT - R_PNG.*cos(theta_PNG);
Y_PNG = params.YT - R_PNG.*sin(theta_PNG);

% Required Performance Parameters ITCG
T_go_PNG = params.T_d - t_PNG;

T_go_estimate_PNG = (1 + (Heading_PNG - theta_PNG).^2 / 10) .* (R_PNG / params.V);

Impact_Time_Error_PNG = T_go_PNG - T_go_estimate_PNG;

y_dot = zeros(length(t_PNG), 3);
for i = 1:length(t_PNG)
    y_dot(i,:) = PNG(t_PNG(i), y(i,:)', params)';
end

alpha_dot_PNG = y_dot(:,3);

% Acceleration
a_PNG = params.V*alpha_dot_PNG;

% LOS rate
theta_dot_PNG = y_dot(:,2);


%% Plots
comparison_plots