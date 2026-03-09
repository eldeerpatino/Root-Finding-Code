% Script: homework_3_Patino
%
% This script runs a sequence of plots and computations to approximate the
% root of the function f(x) = sin(x). It calls 3 different functions to
% calculate the approximation using a closed bracketing method and an open
% method for approximations. It fist evaluates sin(x) and its derivative at
% the value x = 1 and plots it just to give us a visual on the function and
% what we are going to need to do for the approximation methods. Next, it
% uses the significantDigitsPercentTolerance function to get a stopping
% criteria eps_S, which turns into e_s to give us a certain number of
% significant digits our approximation methods need to solve for so it
% doesnt run infinitely. Then, it calls the bisectionMethod function to
% solve for the approximation of the root of sin(x), which we know is pi,
% to 10 significant digits. It then does the exact same thing as before but
% this time, it calls the newtonRaphsonMethod function to calculate the
% approximation of pi using the Newton Raphson method, an open method.
% Finally, it calculates the mass of a falling parachutist moving at 35 m/s
% using the bisection method and plots the relative error so we can get a
% visual look at the convergence.
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 3
% Date: Saturday, February 28, 2026

format compact
format short
clear all
close all
clc

% This is for part 1. This part uses anonymous functions to evaluate sin(x)
% and its derivative at x = 1 and displays it down in the command window

f = @sin;
dfdx = @cos;

x = 1;
sin_value = f(x);
cos_value = dfdx(x);

disp('Part 1: f(1) and f''(1) Values')
fprintf('sin(1) = %.12f\n', sin_value)
fprintf('cos(1) = %.12f\n', cos_value)

% This part just plots our functions from part 1 from 0 to 2pi and formats
% the plot

x_for_plot = linspace(0, 2 * pi, 1000);
y_for_plot = f(x_for_plot);
figure;
plot(x_for_plot, y_for_plot, 'b', 'LineWidth', 2);
xlabel('x (rad)');
xlim([0, 2 * pi]);
ylabel('sin(x)');
title('Plot of sin(x) from 0 to 2\pi');
grid on;

% This is for part 3. This part uses the significantDigitsPercentTolerance
% function and the bisectionMethod function to calculate the value of pi
% using bisection method and the number of iterations required

eps_S = significantDigitsPercentTolerance(10);
[x_r, iter] = bisectionMethod(3, 4, f, eps_S);

% This part just prints out the results down below in the command window

disp('Part 3: x_r and Iteration Values w/ Bisection Method')
fprintf('x_r = %.10g\n', x_r)
fprintf('Iterations = %d\n', iter)

% This is for part 4. This part uses the significantDigitsPercentTolerance
% function and the newtonRaphsonMethod function to calculate the value of
% pi using Newton Raphson method and the number of iterations required

eps_S = significantDigitsPercentTolerance(10);

x_0 = 3;
dfdr = dfdx;
e_s = eps_S;
[x_r, iter] = newtonRaphsonMethod(x_0, f, dfdr, e_s);

% This part just prints out the results down below in the command window

disp('Part 4: x_r and Iteration Values w/ Newton Raphson Method')
fprintf('x_r = %.10g\n', x_r)
fprintf('Iterations = %d\n', iter)

% This is for part 5, the falling parachutist. We will be using bisection
% method for this

% These are just our initial parameters

g = 9.81; % Gravity [m/s^2]
cD = 15; % Drag coefficient [kg/s]
v = 35; % Target velocity [m/s]
t = 9; % Time [s]

% This is our function handle for the equation of the falling parachutist

f = @(m) ((g * m) / cD) * (1 - exp(-(cD / m) * t)) - v;

% This is just the tolerance for the number of sig figs (uses
% significantDigitsPercentTolerance function)

eps_S = significantDigitsPercentTolerance(10);
e_s = eps_S;

% This calls the bisectionMethod function and calculates our value of mass

[x_r, iter] = bisectionMethod(1, 1000, f, e_s);

% This part just prints out the results into the command window

disp('Part 5: Mass and Iteration Values of the Falling Parachutist')
fprintf('Mass = %.10g kg\n', x_r)
fprintf('Iterations = %d\n', iter)

% This part plots (using plot and semilogy) to show the convergence with the method. It also creates
% a history for our e_a so we can actually see the convergence within the
% plot

a_0 = 1;
b_0 = 1000;
mass = x_r;
k = 1:iter;
error_abs = (b_0 - a_0) ./ (2.^k);
error_pct = 100 .* (error_abs ./ mass);

figure;
plot(k, error_pct, 'b', 'LineWidth', 2);
grid on;
xlabel('Iteration');
ylabel('Percent Relative Error (e_a)');
title('Bisection Method Convergence for Falling Parachutist (Plot)');

figure;
semilogy(k, error_pct, 'b', 'LineWidth', 2);
grid on;
xlabel('Iteration');
ylabel('Percent Relative Error (e_a)');
title('Bisection Method Convergence for Falling Parachutist (Semilogy)');
