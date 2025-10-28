% Definirea funcției care calculează probabilitatea pentru o distribuție gaussiană multivariată
function probability = gaussian_distribution(X, mean_value, variance)
  % Obținerea numărului de caracteristici (coloane) din 'X'
  n = size(X, 2);
  % Calcularea probabilității folosind formula pentru distribuția gaussiană multivariată
  % Formula include: un termen scalar, o exponențială negativă și o sumă
  % Termenul scalar este inversul produsului dintre: (2*pi) ridicat la puterea (n/2) și rădăcina pătrată a determinantului matricei de varianță
  % Exponențiala negativă este aplicată pe o sumă
  % Suma este calculată pe a doua dimensiune (coloane) și include produsul dintre: diferența dintre 'X' și valoarea medie, inversa pseudo a matricei de varianță și diferența dintre 'X' și valoarea medie
  probability = (1 / ((2 * pi) ^ (n / 2) * (det(variance) ^ 0.5))) * exp(-0.5 * sum(((X - mean_value) * pinv(variance)) .* (X - mean_value), 2));
endfunction