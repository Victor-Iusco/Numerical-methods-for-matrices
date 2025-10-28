function [P] = get_lower_inverse(L)
    % Verifica daca matricea este patratica si inferior triunghiulara
    if ~issquare(L) || ~istril(L)
        error('Input must be a square, lower triangular matrix.');
    end
    % Calculeaza inversa matricei L
    P = inv(L);
endfunction
