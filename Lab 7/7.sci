clc;
clear;
funcprot(0);

// Ham tinh tich chap tuyen tinh bang FFT (su dung zero-padding)
function y = linconv_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    
    N1 = length(x);
    N2 = length(h);
    L = N1 + N2 - 1;
    
    x_pad = [x, zeros(1, L - N1)];
    h_pad = [h, zeros(1, L - N2)];
    
    y = ifft(fft(x_pad) .* fft(h_pad));
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction

// --- Du lieu kiem chung ---
x = [1, 2, 3, 4, 5];
h = [2, -1, 3];

y_fft = linconv_fft(x, h);
y_builtin = convol(x, h);
sai_so = max(abs(y_fft - y_builtin));

// --- In ket qua ---
disp("--- BAI 7: KIEM CHUNG TICH CHAP TUYEN TINH ---");
disp("Input x:");
disp(x);
disp("Input h:");
disp(h);
disp("Ket qua bang ham linconv_fft:");
disp(y_fft);
disp("Ket qua bang lenh convol cua Scilab:");
disp(y_builtin);
disp("Sai so lon nhat:");
disp(sai_so);
