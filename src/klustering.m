function S = klustering(A, q, k)
% Dokumenten uttrycks i en bas av k (ortogonaliserade) centroider, och
% frågorna jämförs med dokumenten i det k-dimensionella rummet.
%   A : termdokumentmatris (m x n), q : frågor (m x p), k : antal kluster
%   S : n x p, S(j,i) = cosinus mellan dokument j och fråga i (i k-rummet)

% Steg1: Normerna dokumentkolumnerna i A till längd 1.
An= full(A);
An= An ./ sqrt(sum(An.^2, 1));

% Steg2: k-means ger centroiderna för matrisen C_k
C= Kmedel(An, k, 1e-10);

% Steg 3: Normera centroiderna, sen ortogonalisera med tunn QR: C_k=P_k*R
C= C./ sqrt(sum(C.^2,1));
[P, ~]= qr(C,0);

% Steg 4: Dokumenternas koordinater i den nya basen P_k: G_k=P_k' * A
G= P' * An;

% Steg 5: Frågornas koordinater i den nya basen: q_k= P_k' * q
qk= P' * q;

% Steg 6: Cosinus mellan fråga q_k och g_j i det k-dim- rummet
S= cosinus(G, qk);

end