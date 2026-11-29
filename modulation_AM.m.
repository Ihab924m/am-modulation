clear; clc; close all;

% parametres
Ac = 10;
Am = 5;
fc = 100e3;
fm = 5e3;
m = Am/Ac;

t = 0:1e-7:2e-4;

% signal modulant
subplot(3,1,1)
plot(t, Am*cos(2*pi*fm*t))
grid on
title('Signal modulant')

% porteuse
subplot(3,1,2)
plot(t, Ac*cos(2*pi*fc*t))
grid on
title('Porteuse')

% signal AM avec enveloppe
subplot(3,1,3)
plot(t, Ac*(1+m*cos(2*pi*fm*t)).*cos(2*pi*fc*t))
hold on
plot(t, Ac*(1+m*cos(2*pi*fm*t)), 'r--')
plot(t, -Ac*(1+m*cos(2*pi*fm*t)), 'r--')
grid on
title('Signal AM')
xlabel('Temps (s)')
