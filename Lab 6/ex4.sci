clc; clear; close;

w = linspace(-%pi, %pi, 1000);

// Dap ung tan so H(e^{jw}) = 1 / (1 + 0.1*e^{-jw} + 0.2*e^{-j2w})
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

mag_H = abs(H);
phase_H = atan(imag(H), real(H));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag_H, 'b', 'LineWidth', 2);
title('Pho bien do |H(e^{jw})|');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_H, 'r', 'LineWidth', 2);
title('Pho pha arg(H(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid();
