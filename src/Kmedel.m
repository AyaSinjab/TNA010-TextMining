function [M, kluster]=Kmedel(A, k, tol)
% A: dokument matrisen med normerade dokumentvektorer a_i per kolumn
% k: antal kluster
% tol: Stoppvillkor
% M: matris med centroiderna m_1 ...m_k som kolumner
% kluster: vektor där kluster(i)=p betyder att dokument a_i tillhör pi_p
% Hela partitioneringen Pi = (pi_1, ..., pi_k) lagras i vektorn kluster


n = size(A, 2);

% Steg 1: slumpmässig startpartitionering Pi(0)
% beräknar centroiderna m_j(0) och Q(Pi(0)).
kluster = randi(k, n, 1);
M = centroider(A, kluster, k, zeros(size(A,1), k));
Q = koherens(A, M, kluster);

% Steg2: för varje vektor (dokument) a_i, hitta och assigna närmaste
% centroid
while true
    for i= 1:n
        a_i=A(:,i);
        % M - a_i ger kolumnerna m_1 - a_i ... m_k - a_i
        avstand= sum((M - a_i).^2,1);
        [~,p]=min(avstand); % p är närmaste centroid
        kluster(i)=p; % assigna a_i till klustret pi_p med centroiden p
    end

    % Steg 3:beräkna centroiderna m_j(t) för den nya partitioneringen Pi(t)
    M = centroider(A, kluster, k, M);

    % Steg 4: kontrollera konvergens och uppdatera kvalitetsmåttet
    % om |Q(Pi(t-1)) - Q(Pi(t))| < tol, stoppa.
    Qny = koherens(A, M, kluster);
    if abs(Q-Qny)<tol
        break;
    end
    Q=Qny;


end
end


function M = centroider(A, kluster, k, M)
% Centroid m_j = (1/n_j) * summan av a_nu i pi_j (Eldén s. 102)
% dvs. medelvärdet av dokumenten i kluster j.

for j = 1:k
    pi_j = (kluster == j);% vilka dokument tillhör pi_j
    if any(pi_j)
        M(:, j) = mean(A(:, pi_j), 2);
    end
end
end

function Q = koherens(A, M, kluster)
% Q(Pi) = summan över j av q_j, där q_j = summan av ||a_nu - m_j||^2
% och mäter hur tätt klustern är (Euclidean dist.)
% ju närmare centroiden dokumenten(vektorerna) är, desto mindre blir q_j
% M(:, kluster) ger för varje dokument centroiden för dess eget kluster.
Q = sum(sum((A - M(:, kluster)).^2));
end


