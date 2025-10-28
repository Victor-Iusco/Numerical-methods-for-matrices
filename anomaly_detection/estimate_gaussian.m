% Definirea funcției care primește o matrice 'X' și returnează valorile medii și varianțele pentru fiecare caracteristică (coloană)
function [mean_values, variances] = estimate_gaussian(X)
  % Calcularea valorilor medii pentru fiecare caracteristică (coloană) din 'X'
  mean_values = mean(X, 1);
  % Centrarea datelor prin scăderea valorilor medii din fiecare caracteristică
  X_centrat = X - mean_values;
  % Calcularea varianței pentru fiecare caracteristică prin înmulțirea matricei centrate cu transpusa ei și împărțirea la numărul de rânduri din 'X'
  variances = (X_centrat' * X_centrat)/rows(X);
endfunction