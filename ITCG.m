% Impact time controlled guidance function
function x_dot = ITCG(t,x,params)

    eps = 1e-6;  % Small constant for numerical stability

    % States
    R = x(1);
    theta = x(2);
    alpha = x(3);

    % LOS rate
    R_dot = - params.V*cos(alpha - theta);

    % LOS angle rate
    theta_dot = - params.V*sin(alpha - theta) / R;
    
    % Actual Time-to-go
    T_go = params.T_d - t;

    % Estimated time-to-go
    T_go_hat = (1 + (alpha - theta)^2 / 10)*(R / params.V);
    
    % Time-to-go error
    e_T = T_go - T_go_hat;

    % ITCG Command
    term = 240 * params.V^5 / ((params.N * params.V * (theta_dot + eps))^2 * R^3);
    sqrt_arg = 1 + term * e_T;
    sqrt_arg = max(sqrt_arg, 0);  % if sqrt_arg becomes negative, then take it 0
    a = params.N * params.V * theta_dot * (1.5 - 0.5 * sqrt(sqrt_arg));

    % Heading rate
    alpha_dot = a / params.V;

    % State equation
    x_dot = [R_dot; theta_dot; alpha_dot];
end