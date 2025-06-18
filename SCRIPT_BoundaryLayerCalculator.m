clc
% Quick calculator for boundary layer problems in CFD
% github.com/rafaelmichelis-CL
% :D

% Fluid selection
fprintf('------------------------------------------------------------------\n')
fprintf('FLUID SELECTION:\n')
fprintf('1 - Water (20°C)\n')
fprintf('2 - Air (15°C)\n')
fprintf('3 - Custom fluid\n')

while true
    fluid_choice = input('Select the fluid (1, 2 or 3): ');
    if ismember(fluid_choice, [1, 2, 3])
        break;
    else
        fprintf('Invalid option. Please enter 1, 2, or 3.\n');
    end
end

switch fluid_choice
    case 1
        rho = 998.2;       % [kg/m³]
        mu = 1.002e-3;     % [Pa·s]
        fprintf('Water properties loaded: ρ = %.1f [kg/m³], μ = %.3e [Pa·s]\n', rho, mu)
    case 2
        rho = 1.225;       % [kg/m³]
        mu = 1.7894e-5;    % [Pa·s]
        fprintf('Air properties loaded: ρ = %.3f [kg/m³], μ = %.5e [Pa·s]\n', rho, mu)
    case 3
        rho = input_with_check('Enter the fluid density (ρ) in [kg/m³]: ', @(x)x > 0);
        mu = input_with_check('Enter the fluid dynamic viscosity (μ) in [Pa·s]: ', @(x)x > 0);
end

% Setup: flow and geometry parameters
fprintf('------------------------------------------------------------------\n')
fprintf('SETUP:\n')
velmag = input_with_check('Enter the fluid velocity magnitude (v) in [m/s]: ', @(x)x > 0);
L = input_with_check('Enter the characteristic length (L) in [m]: ', @(x)x > 0);

% Meshing parameters
fprintf('------------------------------------------------------------------\n')
fprintf('MESHING:\n')
yplus = input_with_check('Enter the desired y⁺ value: ', @(x)x > 0);
N = input_with_check('Enter the number of layers (N): ', @(x)x == floor(x) && x > 1);
G = input_with_check('Enter the growth rate (G): ', @(x)x > 1);

% Output units
fprintf('------------------------------------------------------------------\n')
while true
    units = input('Report in meters (1) or millimeters (2)?: ');
    if ismember(units, [1, 2])
        break;
    else
        fprintf('Invalid input. Please enter 1 or 2.\n');
    end
end

% Calculations
Re_L = rho * velmag * L / mu;

if Re_L < 5e5
    delta_99 = 0.491 * L / sqrt(Re_L);
else
    delta_99 = 0.38 * L / Re_L^(1/5);
end

c_f = (2 * log10(Re_L) - 6.5)^-2.3;
tau_wall = 0.5 * c_f * rho * velmag^2;
u_tau = sqrt(tau_wall / rho);
y_h = (mu * yplus) / (2 * rho * u_tau);
y_f = y_h * G^(N - 1);
y_T = y_h * (1 - G^N) / (1 - G);

% Unit conversion
if units == 2
    factor = 1000;
    unit_str = '[mm]';
else
    factor = 1;
    unit_str = '[m]';
end

% Final report
fprintf('------------------------------------------------------------------\n')
fprintf('REPORT:\n')
fprintf('Reynolds number (Re_L) is: %.2e\n', Re_L)
fprintf('The first layer height (yₕ) is: %f %s\n', y_h * factor, unit_str)
fprintf('The last layer height (yₓ) is: %f %s\n', y_f * factor, unit_str)
fprintf('The boundary layer thickness (δ₉₉) is: %f %s\n', delta_99 * factor, unit_str)
fprintf('The total inflation height (yₜ) is: %f %s\n', y_T * factor, unit_str)
fprintf('------------------------------------------------------------------\n')

if y_T < delta_99
    fprintf('RECOMMENDATION:\n')
    fprintf('Since yₜ < δ₉₉ , consider increasing G and/or N.\n');
    fprintf('------------------------------------------------------------------\n')
end

% Helper function for robust input
function val = input_with_check(prompt, validator)
    while true
        val = input(prompt);
        if isnumeric(val) && isscalar(val) && validator(val)
            break;
        else
            fprintf('Invalid input. Please try again.\n');
        end
    end
end