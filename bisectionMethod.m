function [x_r, iter] = bisectionMethod(x_l, x_u, f, e_s)

% This function uses the bisection method closed bracketing method to
% approximate the value of a function. It takes the inputs x_l, x_u, f, and
% e_s to compute the approximate value using bisection method. It first
% checks the validity of the inputs before begining a while loop that runs
% the bisection method by multiplying each bound by the value of the
% function and determining whether to set a new upper bound or lower bound.
% It then outputs our approximation x_r and the total number of iterations
% required under the criteria e_s.
%
% Inputs:
% x_l: This is the lower bound of the bracket
% x_u: This is the upper bound of the bracket
% f: This is our function handle f (function we are solving)
% e_s: This is the stopping criteria found from the 
% significantDigitsPercentTolerance function
%
% Outputs:
% x_r: Approximation value based off e_s
% iter: Total number of iterations required to get our approximation x_r
% under the e_s criteria
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 3
% Date: Saturday, February 28, 2026

% This part is just a check on the inputs to make sure that f is a function
% handle, x_u is greater than x_l, and that f(x_l) and f(x_u) have opposite
% signs

if ~isa(f, 'function_handle')
    error('f must be a function handle');
end

if x_l >= x_u
    error('x_l MUST be LESS than x_u');
end

f_l = f(x_l);
f_u = f(x_u);

if f_l * f_u > 0
    error('f(x_l) and f(x_u) must have opposite signs.');
end

% These are just initial values

iter = 0;
x_r = x_l;
x_r_old = NaN;
max_iter = 1000;

% This part begins the bisection method. This first part runs a while loop
% that begins an iteration and calculates the midpoint

while true
    iter = iter + 1;
    x_r = (x_l + x_u) / 2;

    % This part determines the interval that contains the root and chooses
    % the appropriate new upper and lower bounds, including stopping the
    % loop once we achieve the root

    f_r = f(x_r);
    if f_l * f_r < 0
        x_u = x_r;
        f_u = f_r;
    elseif f_u * f_r < 0
        x_l = x_r;
        f_l = f_r;
    else
        break
    end

    % This part computes the approximate percent relative error e_a,
    % including a fallback in case of a division by 0

    if iter == 1
        e_a = Inf;
    else
        if x_r ~= 0
            e_a = abs((x_r - x_r_old) / x_r) * 100;
        else
            e_a = abs(x_r - x_r_old) * 100;
        end
    end

    % This is our stopping criteria and a warning for when you reach the
    % maximum iterations set earlier

    if e_a <= e_s
        break
    end
    if iter >= max_iter
        warning('Max iterations reached (%d). This is the final approx', max_iter);
        break
    end

    x_r_old = x_r;
end
end
