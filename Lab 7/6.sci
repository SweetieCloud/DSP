clc;
clear;
funcprot(0);

// 1. Ham tinh tich chap vong bang DFT (FFT/IFFT)
function y = circonv_fft(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    N = length(x);
    if N <> length(h) then
        error("Hai chuoi phai co cung do dai!");
    end
    
    y = ifft(fft(x) .* fft(h));
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction

// 2. Ham tinh tich chap vong truc tiep (khong dung DFT)
function y = circonv_direct(x, h)
    x = matrix(x, 1, -1);
    h = matrix(h, 1, -1);
    N = length(x);
    if N <> length(h) then
        error("Hai chuoi phai co cung do dai!");
    end
    
    y = zeros(1, N);
    for n = 0:N-1
        s = 0;
        for m = 0:N-1
            idx = pmodulo(n - m, N);
            s = s + x(m + 1) * h(idx + 1);
        end
        y(n + 1) = s;
    end
endfunction

// --- Du lieu kiem chung ---
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = circonv_fft(g, h);
y_direct = circonv_direct(g, h);
sai_so = max(abs(y_fft - y_direct));

// --- In ket qua ---
disp("--- BAI 6: KIEM CHUNG TICH CHAP VONG ---");
disp("Input g:");
disp(g);
disp("Input h:");
disp(h);
disp("Ket qua bang FFT:");
disp(y_fft);
disp("Ket qua tinh truc tiep:");
disp(y_direct);
disp("Sai so lon nhat giua 2 cach:");
disp(sai_so);
