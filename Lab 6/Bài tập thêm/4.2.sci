clc; clear; close;

A = 1;
a = 2;
Omega = linspace(-20, 20, 1000);

// --- Cau (a): xa(t) = A * exp(-a*t) * u(t) ---
Xa_1 = A ./ (a + %i * Omega);
mag_1 = abs(Xa_1);
phase_1 = atan(imag(Xa_1), real(Xa_1));

scf(0); clf();
subplot(2, 1, 1);
plot(Omega, mag_1, 'b', 'LineWidth', 2);
title('Cau (a): Pho bien do |Xa(j*Omega)| (A=1, a=2)');
xlabel('Tan so goc Omega (rad/s)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(Omega, phase_1, 'r', 'LineWidth', 2);
title('Cau (a): Pho pha arg(Xa(j*Omega))');
xlabel('Tan so goc Omega (rad/s)');
ylabel('Pha (rad)');
xgrid();

// --- Cau (b): xa(t) = A * exp(-a*|t|) ---
Xa_2 = (2 * a * A) ./ (a^2 + Omega.^2);
mag_2 = abs(Xa_2);
phase_2 = atan(imag(Xa_2), real(Xa_2));

scf(1); clf();
subplot(2, 1, 1);
plot(Omega, mag_2, 'b', 'LineWidth', 2);
title('Cau (b): Pho bien do |Xa(j*Omega)| (A=1, a=2)');
xlabel('Tan so goc Omega (rad/s)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(Omega, phase_2, 'r', 'LineWidth', 2);
title('Cau (b): Pho pha arg(Xa(j*Omega))');
xlabel('Tan so goc Omega (rad/s)');
ylabel('Pha (rad)');
set(gca(), "data_bounds", [-20, -1; 20, 1]);
xgrid();
