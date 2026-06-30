clc; clearvars; close all;

% Load saved simulation data
load('missile_data.mat', 'missiles', 'params', 'target');

% Trajectory plot
figure('Name','Salvo Attack'); hold on; axis equal; grid on;
plot(target.XT, target.YT, 'kp', 'MarkerSize', 20, 'MarkerFaceColor', 'y');

for i = 1:length(missiles)
    plot(missiles(i).X, missiles(i).Y, '-', 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
    plot(missiles(i).X(1), missiles(i).Y(1), 'o', 'MarkerSize', 8, 'MarkerFaceColor', missiles(i).color);
    txt = sprintf('%s\n$T_{go} = %.1f$ s', missiles(i).name, missiles(i).impact_time);
    text(missiles(i).X(1), missiles(i).Y(1), txt, 'FontSize', 18);
end
xlabel('Downrange $(m)$');
ylabel('Crossrange $(m)$');
title('Salvo Attack Trajectories');
legend();

% Heading angles
figure('Name','Heading Angles'); hold on;
for i = 1:length(missiles)
    plot(missiles(i).t, rad2deg(missiles(i).alpha), 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
end
xlabel('Time $(s)$');
ylabel('$\alpha_{M}$ (deg)');
title('Heading Angle Evolution');
legend();

% Latax
figure('Name','Latax'); hold on;
for i = 1:length(missiles)
    plot(missiles(i).t, missiles(i).a, 'Color', missiles(i).color, 'DisplayName', missiles(i).name);
end
xlabel('Time $(s)$');
ylabel('$a_{M}$ $(\frac{m}{s^2})$');
title('Latax Evolution');
legend();
