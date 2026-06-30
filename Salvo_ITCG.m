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