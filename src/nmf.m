function S = nmf(A, q, k)
    [m, n] = size(A);
    W = rand(m, k);
    H = rand(k, n);
    converged = false;
    prevError = 0;
    tolerance = 10^(-1);
    while (~converged) % Hitta en bra W, H
        H = H.*(W' * A) ./ ((W' * W)*H+eps);
        W = W.*(A * H') ./ (W*(H*H')+eps);
        %H = normalize(H);
        %W = normalize(W);
        currentError = norm(A - W * H)
        if abs(currentError - prevError) < tolerance
            converged = true;
        end
        prevError = currentError;
    end

    [Q, R] = qr(W, 0); % Låt W = QR.
    q_hat = R \ Q' * q; % Lös LeastSquare.
    S = cosinus(H, q_hat); % Räkna ut cos för A och q:s motsvarighet W, H.
end