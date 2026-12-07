clf();
tau = 1; // Chon tham so tau = 1 de minh hoa
F = linspace(-4/tau, 4/tau, 1001);

// Tinh bien doi Fourier Xa(F)
Xa = tau * (sinc(%pi * F * tau)).^2;

// Pho bien do va pho pha
mag = abs(Xa);
phase = zeros(F); // Do Xa(F) thuc va khong am

// Ve pho bien do
subplot(2, 1, 1);
plot(F, mag, 'b-', 'LineWidth', 2);
xgrid();
title("Ex 4.3(a): Pho bien do |Xa(F)| (tau = 1)");
xlabel("Tan so F (Hz)");
ylabel("Bien do");

// Ve pho pha
subplot(2, 1, 2);
plot(F, phase, 'r-', 'LineWidth', 2);
xgrid();
a = gca();
a.data_bounds = [-4/tau, -1; 4/tau, 1]; // Can giua truc y de de nhin
title("Ex 4.3(a): Pho pha arg(Xa(F))");
xlabel("Tan so F (Hz)");
ylabel("Pha (rad)");
