clc; clear; close;

// Khoi tao truc thoi gian doi xung n = -5..5
n = -5:5;
x = [0, 0, 1, 0, -1, 2, 3, 0, 0, 0, 0]; // x(n) tai n = -3..1

// Tinh thanh phan chan xe(n) va le xo(n)
x_rev = x($:-1:1); // x(-n)
xe = 0.5 * (x + x_rev);
xo = 0.5 * (x - x_rev);

// Dich trai xe(n) di 2 mau de co xe(n + 2)
xe_shift = [xe(3:$), 0, 0];

// Tinh y(n) = xe(n + 2) - j * xo(n)
y = xe_shift - %i * xo;

scf(0); clf();

// 1. Ve phan thuc Re{y(n)}
subplot(2, 1, 1);
plot2d3(n, real(y));
a1 = gca();
a1.children(1).children(1).foreground = 2;
a1.children(1).children(1).thickness = 3;
a1.data_bounds = [-6, -0.5; 6, 2.5];
a1.box = "off";
title('Phan thuc Re{y(n)}');
xlabel('Chi so thoi gian (n)');
ylabel('Re{y(n)}');
xgrid(3);

// 2. Ve phan ao Im{y(n)}
subplot(2, 1, 2);
plot2d3(n, imag(y));
a2 = gca();
a2.children(1).children(1).foreground = 2;
a2.children(1).children(1).thickness = 3;
a2.data_bounds = [-6, -2.5; 6, 2.5];
a2.box = "off";
title('Phan ao Im{y(n)}');
xlabel('Chi so thoi gian (n)');
ylabel('Im{y(n)}');
xgrid(3);

disp("Gia tri y(n) tu n = -5 den 3:");
disp([n(1:9); y(1:9)]);
