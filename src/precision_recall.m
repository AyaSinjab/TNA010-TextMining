function [P, R]=precision_recall(S, rel,tol)
% Funktion som mäter medelprecision och recall för en sökmetod
% S är en poängmatris där S(j,i) = cosinus mellan dokument j och fråga i
% rel{i} = relevanta dokument för fråga i (facit)
% tol är en vektor med toleranser, dokument med S >= tol räknas som hämtade

% precision: andel korrekta hämtade dokument Dr/Dt
% Recall: andel av alla korrekt hämtade dokument Dr/Nr
%   Dr = antal hämtade dokument som är relevanta,
%   Dt = totalt antal hämtade dokument,
%   Nr = totalt antal relevanta dokument.

nq = size(S,2); % antalet kolumner i S (alltså queries)
nt = numel(tol); % antalet toleranser i vektorn tol

for t=1:nt % loopa genom alla toleranser
    for i=1:nq % loopa genom alla queries (frågor)
        hamtade= find(S(:,i)>=tol(t)); % dokument som hämtas för fråga i cosinus >= tolerans
        Dt = numel(hamtade);
        Dr = sum(ismember(hamtade, rel{i}));
        Nr = numel(rel{i});

        Rq(i) = Dr / Nr;
        if Dt > 0
            Pq(i) = Dr / Dt;
        else
            Pq(i) = NaN; % inget hämtat, precision odefinierad
        end


    end
    P(t) = mean(Pq,'omitnan'); % medel över frågor som hämtat något
    R(t) = mean(Rq);
end

end