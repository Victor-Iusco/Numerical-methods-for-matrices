function [L] = cholesky(A)
    % Asigura ca matricea A este patratica
    [n, m] = size(A);
    if n ~= m
        error('Matrix A must be square');
    end

    % Initializeaza matricea L cu 0
    L = zeros(n, n);

    % Descompunerea Cholesky
    for i = 1:n
        for j = 1:i
            if i == j
                % Diagonala principala
                L(i, j) = sqrt(A(i, i) - sum(L(i, :) .^ 2));
            else
                % Celelalte elemente
                L(i, j) = (A(i, j) - sum(L(i, :) .* L(j, :))) / L(j, j);
            end
        end
    end
endfunction

