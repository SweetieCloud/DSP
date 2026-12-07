clc; clear; close;

N = 8;
n = 0:N-1;

// Tao mot chu ky cua tin hieu x(n)
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);

// Tinh he so DTFS c_k va pho cong suat |c_k|^2
c_k = fft(x) / N;
c_k(abs(c_k) < 1e-12) = 0;
P_k = abs(c_k).^2;

k = 0:N-1;
k_shift = -N/2 : N/2 - 1;
w_shift = k_shift * (2*%pi / N);
P_shift = fftshift(P_k);

scf(1); clf();

// 1. Pho cong suat theo chi so hai k = 0..7
subplot(2, 1, 1);
plot2d3(k, P_k);
a1 = gca();
a1.children(1).children(1).foreground = 2;
a1.children(1).children(1).thickness = 3;
a1.data_bounds = [-1, 0; 8, 4.5];
a1.box = "off";
title('Phổ công suất |c_k|^2 theo chỉ số hài k');
xlabel('Chỉ số hài (k)');
ylabel('|c_k|^2');
xgrid(3);

// 2. Pho cong suat theo tan so goc w trong [-pi, pi)
subplot(2, 1, 2);
plot2d3(w_shift, P_shift);
a2 = gca();
a2.children(1).children(1).foreground = 2;
a2.children(1).children(1).thickness = 3;
a2.data_bounds = [-%pi - 0.5, 0; %pi + 0.5, 4.5];
a2.box = "off";
title('Phổ công suất theo tần số góc w');
xlabel('Tần số góc w (rad/mẫu)');
ylabel('|c_k|^2');
xgrid(3);

// (b) Tong cong suat trung binh
P_total = sum(P_k);
disp("Cong suat trung binh Px = " + string(P_total));
