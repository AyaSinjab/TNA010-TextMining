clear; clc;
addpath('src');

%% 1. ladda datan
[A, q, rel, dict]=ladda_data('data');
%% Kontroller
disp(size(A))                 % förväntat: 4163 1033
disp(size(q))                 % förväntat: 4163 30
disp(numel(vertcat(rel{:})))  % förväntat: 696
disp(cellfun(@numel, rel)')   % relevanta dokument per fråga, 9 till 39