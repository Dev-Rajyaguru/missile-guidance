%% Interception for salvo
function [value, isterminal, direction] = SalvoIntercept(t, x, target)
    
    % States
    X = x(1);
    Y = x(2);

    % Intercept Condition : Range-to-go < 0.4 m
    R = norm([target.XT - X, target.YT - Y]);

    value = R - 0.4;
    isterminal = 1;
    direction = -1;
end