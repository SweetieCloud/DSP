clc; clear; close;

w = linspace(-%pi, %pi, 1000);

// Dap ung tan so H(e^{jw}) va pho tin hieu vao X(e^{jw})
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));

// Pho tin hieu ngo ra Y(e^{jw})
Y = H .* X;

mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
title('Pho bien do |Y(e^{jw})|');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
title('Pho pha arg(Y(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid();
