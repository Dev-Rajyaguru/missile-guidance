% Impact time controlled guidance function
function y_dot = PNG(t,y,params)

    % States
    R = y(1);
    theta = y(2);
    alpha = y(3);

    % LOS rate
    R_dot = - params.V*cos(alpha - theta);

    % LOS angle rate
    theta_dot = - params.V*sin(alpha - theta) / R;

    % PNG Command
    a = params.N * params.V * theta_dot;

    % Heading rate
    alpha_dot = a / params.V;

    % State equation
    y_dot = [R_dot; theta_dot; alpha_dot];
end