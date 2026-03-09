function [x_r, iter] = newtonRaphsonMethod(x_0, f, dfdr, e_s)

% This function uses the Newton Raphson open method to approximate the
% value of a function. It takes the inputs x_0, f, dfdr, and e_s to compute
% the Newton Raphson method by first checking for the validity of the
% inputs. Once it does that, it begins a while loop that uses the Newton
% Raphson equation of x_r_new = x_r - (fx / dfdx) to approximate new x_r
% values after every iteration and spits out our x_r approximation
% alongside the total number of iterations it used to achieve our desired
% x_r value under the e_s criteria.
%
% Inputs:
% x_0: This is our initial guess (should be close to the root)
% f: This is our function handle f (function we are solving)
% dfdr: This is the derivative of the function handle f (derivative of the
% function we are solving)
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

% This part is just a check on our inputs. It checks to see that x_0 is a
% numeric scalar, that f and dfdr are function handles, and that e_s is non
% negatve and numeric scalar

if ~isscalar(x_0) || ~isnumeric(x_0)
    error('x_0 must be a numeric scalar');
end

if ~isa(f, 'function_handle') || ~isa(dfdr, 'function_handle')
    error('f and dfdr must be a function handle');
end

if ~isscalar(e_s) || ~isnumeric(e_s) || e_s < 0
    error('e_s must be non negative and a numeric scalar');
end

% These are just initial values

iter = 0;
x_r = x_0;
x_r_old = NaN;
max_iter = 1000;

% This part begins the Newton Raphson method. This first part runs a
% while loop that begins an iteration and calculates our fx and dfdx

while true
    iter = iter + 1;
    fx = f(x_r);
    dfdx = dfdr(x_r);

    % This part checks for derivatives near 0 to avoid large steps or
    % divisions by 0

    if dfdx == 0
        warning('Derivative is zero at x = %g. This is current approx', x_r);
        break
    end

    % This is our newton step

    x_r_new = x_r - (fx / dfdx);

    % This part computes the relattive error with a fallback incase x_new
    % == 0

    if iter == 1
        e_a = Inf;
    else
        if x_r_new ~= 0
            e_a = abs((x_r_new - x_r) / x_r_new) * 100;
        else
            e_a = abs(x_r_new - x_r) * 100;
        end
    end

    % This part updates our x_r values

    x_r_old = x_r;
    x_r = x_r_new;

    % This is our stopping criteria and a warning for when you reach the
    % maximum iterations set earlier

    if e_a <= e_s
        break
    end

    if iter >= max_iter
        warning('Max iterations reached (%d). This is the final approx', max_iter);
        break
    end
end
end
