% Interception event
function [value, isterminal, direction] = Interception(t,x)

    % Range-to-go
    R = x(1);

    value = R - 0.1;
    isterminal = 1;
    direction = 0;
end