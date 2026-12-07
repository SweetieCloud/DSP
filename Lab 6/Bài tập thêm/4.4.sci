clc; clear; close;

N = 6;
x_period = [3, 2, 1, 0, 1, 2];

// Tin hieu tuan hoan x(n) trong khoang n = -6..6
n = -6:6;
x_n = [3, 2, 1, 0, 1, 2, 3, 2, 1, 0, 1, 2, 3];

// Tinh he so DTFS c_k
c_k = fft(x_period) / N;
c_k(abs(c_k) < 1e-12) = 0;

k = 0:N-1;
mag_ck = abs(c_k);
phase_ck = atan(imag(c_k), real(c_k));

scf(0); clf();

// 1. Ve tin hieu x(n)
subplot(3, 1, 1);
plot2d3(n, x_n);
a1 = gca();
a1.children(1).children(1).foreground = 2; // Mau xanh duong
a1.children(1).children(1).thickness = 3;  // Do day net ve
a1.data_bounds = [-8, 0; 8, 3.5];
a1.box = "off";
xlabel('Chỉ số thời gian (n)');
ylabel('Biên độ x(n)');
xgrid(3); // Luoi net dut mau xanh la

// 2. Ve pho bien do |c_k|
subplot(3, 1, 2);
plot2d3(k, mag_ck);
a2 = gca();
a2.children(1).children(1).foreground = 2;
a2.children(1).children(1).thickness = 3;
a2.data_bounds = [-1, 0; 6, 2];
a2.box = "off";
title('Phổ biên độ |c_k|');
ylabel('|c_k|');
xgrid(3);

// 3. Ve pho pha arg(c_k)
subplot(3, 1, 3);
plot2d3(k, phase_ck);
a3 = gca();
a3.children(1).children(1).foreground = 2;
a3.children(1).children(1).thickness = 3;
a3.data_bounds = [-1, -1; 6, 1];
a3.box = "off";
title('Phổ pha arg(c_k)');
xlabel('Chỉ số hài (k)');
ylabel('Pha (rad)');
xgrid(3);

// (b) Kiem tra dinh ly Parseval
P_time = sum(abs(x_period).^2) / N;
P_freq = sum(abs(c_k).^2);
disp("Cong suat mien thoi gian P_time = " + string(P_time));
disp("Cong suat mien tan so  P_freq = " + string(P_freq));
