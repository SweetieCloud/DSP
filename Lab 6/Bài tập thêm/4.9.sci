clc; clear; close;

w = linspace(-%pi, %pi, 1000);

// --- Cau (a): x(n) = u(n) - u(n - 6) ---
na = 0:5;
xa = ones(1, 6);
Xa = xa * exp(-%i * na' * w);

scf(0); clf();
subplot(2, 1, 1);
plot(w, abs(Xa), 'b', 'LineWidth', 2);
title('Cau (a): Pho bien do |Xa(e^{jw})|');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid(3);

subplot(2, 1, 2);
plot(w, atan(imag(Xa), real(Xa)), 'r', 'LineWidth', 2);
title('Cau (a): Pho pha arg(Xa(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid(3);

// --- Cau (f): x(n) = 2 - 0.5*n voi |n| <= 4 ---
nf = -4:4;
xf = 2 - 0.5 * nf;
Xf = xf * exp(-%i * nf' * w);

scf(1); clf();
subplot(2, 1, 1);
plot(w, abs(Xf), 'b', 'LineWidth', 2);
title('Cau (f): Pho bien do |Xf(e^{jw})|');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid(3);

subplot(2, 1, 2);
plot(w, atan(imag(Xf), real(Xf)), 'r', 'LineWidth', 2);
title('Cau (f): Pho pha arg(Xf(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid(3);

// --- Cau (g): x(n) = {-2, -1, 0(n=0), 1, 2} ---
ng = -2:2;
xg = [-2, -1, 0, 1, 2];
Xg = xg * exp(-%i * ng' * w);
// Khu sai so thuc rat nho de pho pha chinh xac tai +/- pi/2
Xg_clean = clean(Xg, 1e-12);

scf(2); clf();
subplot(2, 1, 1);
plot(w, abs(Xg_clean), 'b', 'LineWidth', 2);
title('Cau (g): Pho bien do |Xg(e^{jw})|');
xlabel('Tan so goc w (rad/mau)');
ylabel('Bien do');
xgrid(3);

subplot(2, 1, 2);
plot(w, atan(imag(Xg_clean), real(Xg_clean)), 'r', 'LineWidth', 2);
title('Cau (g): Pho pha arg(Xg(e^{jw}))');
xlabel('Tan so goc w (rad/mau)');
ylabel('Pha (rad)');
xgrid(3); 
