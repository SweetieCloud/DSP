// Bai 5a: Ve tin hieu x(n) = sin((2*pi*2*n)/N), N = 20, 0 <= n <= 19
clc;
clear;
clf;

N = 20;
n = 0:N-1;
x = sin((2 * %pi * 2 * n) / N);

// Ve tin hieu roi rac (dang stem) va danh dau diem mau
plot2d3(n, x);
plot(n, x, 'ro');

xgrid();
xlabel("n");
ylabel("x(n)");
title("Tin hieu x(n) = sin((4*pi*n)/20) voi 0 <= n <= 19");
