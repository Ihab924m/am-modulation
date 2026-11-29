clear; clc; close all;

Ac = 10; Am = 5;
fc = 100e3; fm = 5e3;
m = Am/Ac;

fs = 1e6;
N = 2000;
t = (0:N-1)/fs;

message = Am*cos(2*pi*fm*t);
s = Ac*(1+m*cos(2*pi*fm*t)).*cos(2*pi*fc*t);

f = (0:N/2-1)*fs/N;
M = abs(fft(message))/N*2;  M = M(1:N/2);
S = abs(fft(s))/N*2;        S = S(1:N/2);

subplot(2,1,1)
plot(f, M)
grid on
title('Spectre du message')
xlabel('Fréquence (Hz)')
ylabel('Amplitude')
xlim([0 10e3])

subplot(2,1,2)
plot(f, S)
grid on
title('Spectre du signal AM')
xlabel('Fréquence (Hz)')
ylabel('Amplitude')
xlim([80e3 120e3])
