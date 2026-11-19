function [A, q, rel, dict]=ladda_data(datamapp)
%Funktion för att ladda termdokumentmatrisen A, frågorna q, och facit rel

S=load(fullfile(datamapp, 'text-mining-medline_stemmed.mat'));
A=S.A;
q = S.q;
dict = S.dict;

R=load(fullfile(datamapp, 'MED.REL'), '-ascii');
nq = size(q, 2);
rel = cell(nq, 1);
for i = 1:nq
    rel{i} = R(R(:,1) == i, 3);
end
end