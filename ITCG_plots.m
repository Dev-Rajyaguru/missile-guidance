% Plots
setPlotDefaults
if showPlots == 1
    % Heading Angle Plot
    figure('Name','Heading Angle');
    plot(t, rad2deg(Heading));
    title('Missile Heading Angle $\alpha$');
    xlabel('Time $t$ (s)');
    ylabel('$\alpha$ (deg)');
    
    % Range-to-go Plot
    figure('Name','Range-to-go');
    plot(t, R);
    title('Range-to-go $R_{go}$');
    xlabel('Time $t$ (s)');
    ylabel('$R_{go}$ (m)');
    
    % LOS Angle Plot
    figure('Name','LOS Angle');
    plot(t, rad2deg(theta));
    title('Line-of-Sight Angle $\theta$');
    xlabel('Time $t$ (s)');
    ylabel('$\theta$ (deg)');
    
    % LOS Rate Plot
    figure('Name','LOS Rate');
    plot(t, rad2deg(theta_dot));
    title('LOS Rate $\dot{\theta}$');
    xlabel('Time $t$ (s)');
    ylabel('$\dot{\theta}$ (deg/s)');
    
    % Acceleration (Latax) Plot
    figure('Name','Latax');
    plot(t, a);
    title('Lateral Acceleration $a_{M}$');
    xlabel('Time $t$ (s)');
    ylabel('$a_{M}$ (m/s$^2$)');
    
    % Impact Time Error Plot
    figure('Name','Impact Time Error');
    hold on;
    plot(t, Impact_Time_Error, 'LineWidth', 3.5);
    plot(t, T_go, '--', 'LineWidth', 2.5);
    plot(t, T_go_estimate, ':', 'Color',[0 0.5 0], 'LineWidth', 2.5);
    hold off;
    title('Impact Time Error $\epsilon_T$');
    xlabel('Time $t$ (s)');
    ylabel('Time (s)');
    legend('$\epsilon_T$', '$T_{go}$', '$\hat{T}_{go}$');
    
    % Engagement Geometry Plot
    figure('Name','Engagement');
    plot(X, Y);
    title('Engagement Geometry');
    xlabel('Downrange $X$ (m)');
    ylabel('Altitude $Y$ (m)');
    axis([0 10000 0 5000]);
    
    % Velocity Phase Space Plot
    figure('Name','Velocity phase space');
    plot(V_theta, V_R);
    title('Velocity Phase Space');
    xlabel('Lateral Velocity $V_{\theta}$ (m/s)');
    ylabel('Radial Velocity $V_R$ (m/s)');
end

if showAnimation == 1    
    figure('Name','Trajectory Animation');
    hold on;

    % Initialize plots 
    traj_plot = plot(X(1), Y(1), 'b-', 'LineWidth', 2, 'DisplayName', 'Trajectory');
    missile_plot = plot(X(1), Y(1), 'o', ...
        'MarkerSize', 10, ...
        'MarkerFaceColor', 'r', ...
        'MarkerEdgeColor', 'k', ...
        'DisplayName', 'Missile');

    target_plot = plot(params.XT, params.YT, 'kp', ...
        'MarkerSize', 15, ...
        'MarkerFaceColor', 'y', ...
        'DisplayName', 'Target');

    % Add time-to-go text
    time_text = text(X(1), Y(1)+200, '', ...
        'FontSize', 18, ...
        'Color', 'k', ...
        'HorizontalAlignment', 'center');

    % Plot formatting
    title('Missile Trajectory Animation');
    xlabel('Downrange (m)'); 
    ylabel('Altitude (m)');
    legend();
    axis equal;
    xlim([min(X) max(X)+1000]);
    ylim([min(Y)-500 max(Y)+500]);

    % Animation loop
    for i = 1:5:length(t)
        % Update missile position
        set(missile_plot, 'XData', X(i), 'YData', Y(i));

        % Update trajectory
        set(traj_plot, 'XData', X(1:i), 'YData', Y(1:i));

        % Display time-to-go
        current_T_go = params.T_d - t(i);
        set(time_text, 'Position', [X(i) Y(i)+200 0], 'String', sprintf('$T_{go} = %.2f$ s', current_T_go));

        % Control speed
        drawnow;
        pause(0.05);
    end
    
    % figure('Name','Trajectory Animation with Heading', 'Position', [100 100 1200 600]);
    % 
    % % Main trajectory subplot
    % subplot(1,2,1);
    % hold on;
    % traj_plot = plot(X(1), Y(1), 'b-', 'LineWidth', 1.5, 'DisplayName', 'Trajectory');
    % missile_plot = plot(X(1), Y(1), 'o', 'MarkerSize', 10, ...
    %                   'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'DisplayName', 'Missile');
    % target_plot = plot(params.XT, params.YT, 'kp', 'MarkerSize', 15, ...
    %                   'MarkerFaceColor', 'y', 'DisplayName', 'Target');
    % time_text = text(X(1), Y(1)+200, '', 'FontSize', 18);
    % title('Trajectory');
    % xlabel('Downrange $X$ (m)'); ylabel('Altitude $Y$ (m)');
    % axis equal;
    % xlim([min(X) max(X)+1000]); ylim([min(Y)-500 max(Y)+500]);
    % legend();
    % 
    % % Heading arrow subplot
    % subplot(1,2,2);
    % hold on;
    % arrow_plot = quiver(0, 0, cos(Heading(1)), sin(Heading(1)), ...
    %               'LineWidth', 2, 'Color', 'r', 'MaxHeadSize', 1);
    % title('Missile Heading');
    % xlabel('$V_x$'); ylabel('$V_y$');
    % xline(0, 'Color', 'k', 'LineStyle', '-');
    % yline(0, 'Color', 'k', 'LineStyle', '-');
    % axis([-1.1 1.1 -1.1 1.1]);
    % axis square;
    % heading_text = text(0, -0.8, '', ...
    % 'Units', 'data', ...
    % 'FontSize', 18, ...
    % 'BackgroundColor', 'white', ...
    % 'EdgeColor', 'black', ...
    % 'LineWidth', 1.5, ...
    % 'Margin', 3, ...
    % 'HorizontalAlignment', 'center');
    % 
    % % Animation loop
    % for i = 1:10:length(t)
    %     % Update main plot
    %     set(missile_plot, 'XData', X(i), 'YData', Y(i));
    %     set(traj_plot, 'XData', X(1:i), 'YData', Y(1:i));
    %     set(time_text, 'Position', [X(i) Y(i)+200 0], ...
    %                   'String', sprintf('$T_{go} = %.1f$ s', params.T_d - t(i)));
    % 
    %     % Update heading arrow
    %     set(arrow_plot, 'UData', cos(Heading(i)), 'VData', sin(Heading(i)));
    %     set(heading_text, 'String', sprintf('$\\alpha = %.1f^\\circ$', rad2deg(Heading(i))));
    % 
    %     drawnow;
    %     pause(0.05);
    % end
end