function [a] = get_prediction_params(K, y, lambda)
  % get_prediction_params: Calculeaza coeficientii predictiei folosind descompunerea Cholesky
  % Variabile de intrare:
  %   K      - Matricea kernel
  %   y      - Vectorul tinta
  %   lambda - Parametrul de regularizare
  % Termenul de regularizare este adaugat la diagonala matricei kernel
  K_reg = K + lambda * eye(size(K));
  % Descompune matricea kernel regularizata folosind descompunerea Cholesky
  L = chol(K_reg, 'lower');
  % Rezolvarea sistemului L * z = y pentru z folosi "forward substitution"
  z = L \ y;
  % Rezolvarea sistemului L' * a = z pentru a folosi "backward substitution"
  a = L' \ z;
endfunction
