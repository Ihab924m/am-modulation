clear; clc; close all;

m = 0:0.01:1;
eta = (m.^2)./(2+m.^2)*100;

plot(m, eta, 'b', 'LineWidth', 2)
grid on
title('Rendement selon le taux de modulation')
xlabel('Taux de modulation m')
ylabel('Rendement \eta (%)')
xlim([0 1])
ylim([0 35])
