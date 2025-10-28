function [a] = get_prediction_params_iterative(K, y, lambda)
    n = size(K, 1); % Dimensiunea matricei K
    A = K + lambda * eye(n); % Matrice modificata A = K + lambda * I
    b = y; % Vectorul tinta
    % Guess initial pentru solutie
    a0 = zeros(n, 1);
    % Toleranta si numarul maxim de iteratii
    tol = 1e-6;
    max_iter = 1000;
    % Rezolvarea sistemului folosind metoda PCG
    [a, flag] = pcg(A, b, tol, max_iter, [], [], a0);
    % Verifica daca PCG a convergat
    if flag != 0
        error('PCG did not converge within the maximum number of iterations.');
    end
endfunction

