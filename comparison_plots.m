% Plots
setPlotDefaults
if showPlots == 1
    % Heading Angle Plot
    figure('Name','Heading Angle');
    plot(t_ITCG, rad2deg(Heading_ITCG), '-', 'DisplayName', 'ITCG');
    hold on;
    plot(t_PNG, rad2deg(Heading_PNG), ':', 'DisplayName', 'PNG');
    hold off;
    title('Missile Heading Angle $\alpha$');
    xlabel('Time $t$ (s)');
    ylabel('$\alpha$ (deg)');
    legend();
    
    % Range-to-go Plot
    figure('Name','Range-to-go');
    plot(t_ITCG, R_ITCG, '-', 'DisplayName', 'ITCG');
    hold on;
    plot(t_PNG, R_PNG, ':', 'DisplayName', 'PNG');
    hold off;
    title('Range-to-go $R_{go}$');
    xlabel('Time $t$ (s)');
    ylabel('$R_{go}$ (m)');
    legend();
    
    % LOS Angle Plot
    figure('Name','LOS Angle');
    plot(t_ITCG, rad2deg(theta_ITCG), '-', 'DisplayName', 'ITCG');
    hold on;
    plot(t_PNG, rad2deg(theta_PNG), ':', 'DisplayName', 'PNG');
    hold off;
    title('Line-of-Sight Angle $\theta$');
    xlabel('Time $t$ (s)');
    ylabel('$\theta$ (deg)');
    legend();
    
    % LOS Rate Plot
    figure('Name','LOS Rate');
    plot(t_ITCG, rad2deg(theta_dot_ITCG), '-', 'DisplayName', 'ITCG');
    hold on;
    plot(t_PNG, rad2deg(theta_dot_PNG), ':', 'DisplayName', 'PNG');
    hold off;
    title('LOS Rate $\dot{\theta}$');
    xlabel('Time $t$ (s)');
    ylabel('$\dot{\theta}$ (deg/s)');
    legend();
    
    % Acceleration (Latax) Plot
    figure('Name','Latax');
    plot(t_ITCG, a_ITCG, '-', 'DisplayName', 'ITCG');
    hold on;
    plot(t_PNG, a_PNG, ':', 'DisplayName', 'PNG');
    hold off;
    title('Lateral Acceleration $a_{M}$');
    xlabel('Time $t$ (s)');
    ylabel('$a_{M}$ (m/s$^2$)');
    legend();
    
    % Impact Time Error Plot
    figure('Name','Impact Time Error');
    hold on;
    plot(t_ITCG, Impact_Time_Error_ITCG, 'Color', [0.00, 0.45, 0.74], 'LineStyle', '--');
    plot(t_ITCG, T_go_ITCG, 'Color', 'k', 'LineStyle', '-', 'LineWidth', 2.5);
    plot(t_ITCG, T_go_estimate_ITCG, 'Color', [0.49, 0.18, 0.56], 'LineStyle', ':');
    plot(t_PNG, Impact_Time_Error_PNG, 'Color', [0.85, 0.33, 0.10], 'LineStyle', '--');
    % plot(t_PNG, T_go_PNG, 'Color', 'r', 'LineStyle', '-');
    plot(t_PNG, T_go_estimate_PNG, 'Color', [0.47, 0.67, 0.19], 'LineStyle', ':');
    hold off;
    title('$T_{go}$ \& Impact Time Errors');
    xlabel('Time $t$ (s)');
    ylabel('$T_{go}$ \& Impact Time Errors (s)');
    
    % Engagement Geometry Plot
    figure('Name','Engagement');
    plot(X_ITCG, Y_ITCG, '-', 'DisplayName', 'ITCG');
    hold on;
    plot(X_PNG, Y_PNG, ':', 'DisplayName', 'PNG');
    hold off;
    title('Engagement Geometry');
    xlabel('Downrange $X$ (m)');
    ylabel('Crossrange $Y$ (m)');
    legend();
    axis([0 10000 0 5000]);
end
