clear; clc; close all;

Ac = 1;
fc = 1000;
fm = 50;
t = 0:1e-5:0.05;
mv = [0.5 1 1.5];

for k = 1:3
    m = mv(k);
    subplot(3,1,k)
    plot(t, Ac*(1+m*cos(2*pi*fm*t)).*cos(2*pi*fc*t))
    hold on
    plot(t, Ac*(1+m*cos(2*pi*fm*t)), 'r--')
    plot(t, -Ac*(1+m*cos(2*pi*fm*t)), 'r--')
    grid on
    title(['Taux de modulation m = ', num2str(m)])
    xlabel('Temps (s)')
end
