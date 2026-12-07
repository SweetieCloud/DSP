clf();
A = 1;
k = -5:5;
ck = (2*A) ./ (%pi * (1 - 4*k.^2));
Pk = abs(ck).^2;

// Pho bien do |c_k|
subplot(2, 1, 1);
plot([k; k], [zeros(k); abs(ck)], 'b-', 'LineWidth', 3);
xgrid(3);
a = gca();
a.data_bounds = [-6, 0; 6, 0.7];
title("Pho bien do |c_k| (A = 1)");
xlabel("Chi so hai k");
ylabel("|c_k|");

// Mat do pho cong suat |c_k|^2
subplot(2, 1, 2);
plot([k; k], [zeros(k); Pk], 'r-', 'LineWidth', 3);
xgrid(3);
a = gca();
a.data_bounds = [-6, 0; 6, 0.45];
title("Mat do pho cong suat |c_k|^2 (A = 1)");
xlabel("Chi so hai k");
ylabel("|c_k|^2");
