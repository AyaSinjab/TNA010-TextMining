clear; clc;
addpath('src');

%% 1. Ladda datan
[A, q, rel, dict]=ladda_data('data');

tol = 0.02:0.02:0.98;  % samma toleranser för alla metoder från 0.02-0.98 i steg om 0.02 (49 st)

%% 2. Baslinje: cosinuslikhet i hela termrummet
S_vek=baslinje(A,q);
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


%% 3a. Klustring för olika k

k_varden=[10 25 50 100];
nk = numel(k_varden);
P_klu = zeros(nk, numel(tol));  % rad i = medelprecision för kvarden(i)
R_klu = zeros(nk, numel(tol));  % rad i = medelrecall för kvarden(i)

for i = 1:nk
    rng(1); % samma startspartionering för varje k
    S_klu = klustering(A, q, k_varden(i));
    [P_klu(i,:), R_klu(i,:)] = precision_recall(S_klu, rel, tol);
end

%% 3b) Non-Negative Matrix Factorization
k_varden=[10 25 50 100];
nk = numel(k_varden);
P_nmf = zeros(nk, numel(tol));
R_nmf = zeros(nk, numel(tol));

for i = 1:nk
    rng(1);
    S_nmf = nmf(A, q, k_varden(i));
    [P_nmf(i,:), R_nmf(i,:)] = precision_recall(S_nmf, rel, tol);
end
%% 4. Jämförelse: baslinje och klustring för alla k
figure;
plot(100*R_vek, 100*P_vek, 'w-o'); hold on;    % baslinjen
for i = 1:nk
    plot(100*R_klu(i,:), 100*P_klu(i,:), '-s');
end
hold off;
xlabel('Recall (%)'); ylabel('Precision (%)');
legend('Vektorrumsmodellen (baslinje)', 'Klustring, k = 10', ...
       'Klustring, k = 25', 'Klustring, k = 50', 'Klustring, k = 100', ...
       'Location', 'northeast');
title('Precision-recall: baslinje och klustring för olika k');
grid on;
saveas(gcf, 'klustring_k_pr.png');

% Tolkning: 
% k = 50 ger högst precision för recall > ca 15 %, t.ex. ca 79 % mot
% baslinjens 59 % vid 40 % recall och ca 42 % mot 25 % vid 80 % recall.
% Resultatet förbättras inte monotont med k:
%  - k = 10 är sämst överallt (under baslinjen): för få centroider, dokument
%    om olika ämnen hamnar i samma kluster.
%  - k = 25 och 50 är bättre än baslinjen: centroiderna länkar relaterade
%    termer men skiljer fortfarande ämnen åt.
%  - k = 100 är bättre vid låg recall men under baslinjen från ca 45 %
%    recall: små kluster, centroiderna liknar enskilda dokument och
%    länkningen mellan termer försvagas.
% Det finns alltså en avvägning, och bästa k ligger mittemellan (här 50).
% Alla k når nästan 100 % recall, baslinjen bara ca 86 %: dokument utan
% gemensamma termer med frågan får cosinus 0 i baslinjen men kan få
% positiv cosinus via centroiderna. Vid så hög recall är precisionen dock
% under 10 %, så nyttan ligger i mitten av kurvan.
% Punkterna under ca 10 % recall bygger på få frågor och är osäkra.

%% 4b. Jämförelse: baslinje och NMF för alla k
figure;
plot(100*R_vek, 100*P_vek, 'w-o'); hold on;    % baslinjen
for i = 1:nk
    plot(100*R_nmf(i,:), 100*P_nmf(i,:), '-s');
end
hold off;
xlabel('Recall (%)'); ylabel('Precision (%)');
legend('Vektorrumsmodellen (baslinje)', 'NMF, k = 10', ...
    'NMF, k = 25', 'NMF, k = 50', 'NMF, k = 100', ...
    'Location', 'northeast');
title('Precision-recall: baslinje och NMF för olika k');
grid on;
saveas(gcf, 'nmf_k_pr.png');
