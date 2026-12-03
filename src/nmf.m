function S = nmf(A, q, k)
    [m, n] = size(A);
    W = rand(m, k);
    H = rand(k, n);
    for i=1:100 % Hitta en bra W, H
        H = H.*(W' * A) ./ ((W' * W)*H+eps);
        W = W.*(A * H') ./ (W*(H*H')+eps);
        normW = vecnorm(W, 2, 1); % 2:a (euclidean) norm på W:s kolumner
        W = W ./ normW;
        H = H .* normW';
    end
% Om man vill normalisera måste man kompensera 
% för den i andra matrisen. Produkten WH blir annars
% inte samma. Normalisering gör att man får samma norm, 
% ex. norm 1 kolumnwis i W. Samma basmatris kan då återanvändas
% och skalan är entydig. Skillnader som uppstår är då i 
% lösningen, inte i W och H:s implementation.

    rel_error = (norm(A - W * H, "fro"))/norm(A, "fro")

    [Q, R] = qr(W, 0); % Låt W = QR.
    q_hat = R \ Q' * q; % Lös LeastSquare.
    S = cosinus(H, q_hat); % Räkna ut cos för A och q:s motsvarighet W, H.
end