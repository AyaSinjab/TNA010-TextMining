function S = cosinus(D,Q)
% Mäter cosinuslikhet mellan varje kolumn i D och varje kolumn i Q,
% alltså vinkeln mellan ett dokument D och en fråga Q. 
% Används för att hitta de relevanta dokumenten för en specifik fråga

normQ=sqrt(sum(Q.^2,1));
normD=sqrt(sum(D.^2,1));

S=full((D'*Q)./(normD' * normQ));

% D en kolumn per dokument (m x n)
% Q en kolumn per fråga (m x p)
% S (n x p) där S(j,i) = cos(vinkeln mellan dokument j och fråga i)
end