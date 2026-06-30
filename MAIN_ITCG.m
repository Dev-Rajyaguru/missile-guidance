clc; clear all; close all;

% Engagement Parameters
params.V = 300;
params.XT = 10^4;
params.YT = 0;
params.N = 3;
params.T_d = 40;

% Plot and Animation Handle
showPlots = 1;
showAnimation = 0;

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
[t, x, te, xe] = ode45(@(t,x) ITCG(t,x,params), tspan, x0, options);

% Check collision
if ~isempty(te)
    disp(['Collision at t = ', num2str(te), ' s']);
else
    disp('No collision occurred.');
end

% Output states
R = x(:,1);
theta = x(:,2);
Heading = x(:,3);

% Missile position
X = params.XT - R.*cos(theta);
Y = params.YT - R.*sin(theta);

% Required Performance Parameters
T_go = params.T_d - t;

T_go_estimate = (1 + (Heading - theta).^2 / 10) .* (R / params.V);

Impact_Time_Error = T_go - T_go_estimate;

x_dot = zeros(length(t), 3);
for i = 1:length(t)
    x_dot(i,:) = ITCG(t(i), x(i,:)', params)';
end

alpha_dot = x_dot(:,3);

% Acceleration
a = params.V*alpha_dot;

% LOS rate
theta_dot = x_dot(:,2);

% V_R & v_theta
V_R = x_dot(:,1);
V_theta = R .* theta_dot;


%%
% Plots
ITCG_plots