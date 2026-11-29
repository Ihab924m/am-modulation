clear; clc; close all;

Ac = 10;
m = 0.5;
fc = 100e3;
fm = 5e3;

f = [fc-fm fc fc+fm];
A = [m*Ac/2 Ac m*Ac/2];

figure;
stem(f,A,'filled','LineWidth',1.5);
grid on;

title('Spectre du signal AM');
xlabel('Fréquence (Hz)');
ylabel('Amplitude');

xlim([90e3 110e3]);
