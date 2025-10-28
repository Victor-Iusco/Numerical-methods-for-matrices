% Definirea funcției care calculează probabilitatea pentru o distribuție gaussiană multivariată
function probabilities = multivariate_gaussian(X, mean_values, variances)
  % Obținerea numărului de caracteristici (coloane) din 'X'
  n = columns(X);
  % Calcularea diferenței dintre fiecare punct de date din 'X' și valorile medii
  mean_diff = X - mean_values;
  % Calcularea probabilităților folosind formula pentru distribuția gaussiană multivariată
  % Formula include: un termen scalar, o exponențială negativă și o sumă
  % Termenul scalar este inversul produsului dintre: (2*pi) ridicat la puterea (n/2) și rădăcina pătrată a determinantului matricei de varianță
  % Exponențiala negativă este aplicată pe o sumă
  % Suma este calculată pe a doua dimensiune (coloane) și include produsul dintre: diferența dintre 'X' și valoarea medie, inversa matricei de varianță și diferența dintre 'X' și valoarea medie
  probabilities = (1 / ((2 * pi) ^ (n / 2) * sqrt(det(variances)))) * exp(-0.5 * sum((mean_diff / variances) .* mean_diff, 2));
endfunction