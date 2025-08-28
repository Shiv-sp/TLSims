%Shiv Patel/400530101

% Transmission Line Parameters
R = 1.8;                     % Ohm/m
G = 0.65e-3;                 % S/m
L = 167e-9;                  % H/m
C = 66.6e-12;                % F/m

% Frequency range
f = 1e9:1e7:10e9;            % 1 GHz to 10 GHz in 10 MHz steps
w = 2*pi*f;                  % Angular frequency

% Complex Propagation Constant γ = sqrt((R + jωL)(G + jωC))
Z = R + 1j*w*L;
Y = G + 1j*w*C;
gamma = sqrt(Z .* Y);

% Attenuation constant α = Re(γ)
alpha = real(gamma);

% Phase constant β = Im(γ)
beta = imag(gamma);

% Phase velocity v_p = ω / β
vp = w ./ beta;

% Characteristic Impedance Z0 = sqrt(Z/Y)
Z0 = sqrt(Z ./ Y);
ReZ0 = real(Z0);
ImZ0 = imag(Z0);

% Plotting using subplots
figure;

subplot(3,2,1);
plot(f/1e9, alpha);
xlabel('Frequency (GHz)');
ylabel('\alpha (Np/m)');
title('Attenuation Constant \alpha');
grid on;

subplot(3,2,2);
plot(f/1e9, beta);
xlabel('Frequency (GHz)');
ylabel('\beta (rad/m)');
title('Phase Constant \beta');
grid on;

subplot(3,2,3);
plot(f/1e9, vp);
xlabel('Frequency (GHz)');
ylabel('v_p (m/s)');
title('Phase Velocity v_p');
grid on;

subplot(3,2,4);
plot(f/1e9, ReZ0);
xlabel('Frequency (GHz)');
ylabel('Re(Z_0) (\Omega)');
title('Real Part of Z_0');
grid on;

subplot(3,2,5);
plot(f/1e9, ImZ0);
xlabel('Frequency (GHz)');
ylabel('Im(Z_0) (\Omega)');
title('Imaginary Part of Z_0');
grid on;

sgtitle('Low-Loss Transmission Line Parameters vs Frequency');






