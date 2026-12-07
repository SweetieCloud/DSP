clc; clear; close;

w = linspace(-%pi, %pi, 1000);

// --- Tin hieu x1(n) = 0.1^n * u(n) ---
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
title('Pho bien do |X1(e^{jw})| - x1(n) = 0.1^n u(n)');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
title('Pho pha arg(X1(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid();

// --- Tin hieu x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3) ---
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

scf(1); clf();
subplot(2, 1, 1);
plot(w, mag_X2, 'b', 'LineWidth', 2);
title('Pho bien do |X2(e^{jw})| - x2(n) = delta(n) + ... + delta(n-3)');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_X2, 'r', 'LineWidth', 2);
title('Pho pha arg(X2(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid();
