clear; clc;
addpath('src');

%% 1. ladda datan
[A, q, rel, dict]=ladda_data('data');

%% cosinuslikhet för basfunktionen
S_vek=baslinje(A,q);

%% utvärdering av basfunktionen

tol = 0.02:0.02:0.5; %toleranser från 0.02-0.5 i steg om 0.02 (25 st)
[P_vek, R_vek] = precision_recall(S_vek, rel, tol); % medelprecision och medelrecall, en per tolerans

figure;
plot(100*R_vek, 100*P_vek, 'o-');
xlabel('Recall (%)'); ylabel('Precision (%)');
title('Vektorrumsmodellen (baslinje)');
grid on;
saveas(gcf, 'baslinje_pr.png');
% Precision-recall-kurvan: varje punkt är en tolerans. Höger i kurvan
% (låg tolerans) hämtas många dokument, hög recall men låg precision.
% Vänster (hög tolerans) hämtas få, hög precision men låg recall.
% En metod är bättre ju högre och längre åt höger kurvan ligger.
% punkterna längst till vänster bygger på få frågor (många hämtar
% inget vid hög tolerans).

% Kontroll
tol_test = [0.1 0.2 0.3];
[Pt, Rt] = precision_recall(S_vek, rel, tol_test);
disp([tol_test' Pt' Rt'])
