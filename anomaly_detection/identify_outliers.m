% Definirea funcției care identifică outlierii într-un set de date 'X', folosind un set de valori de validare 'yval'
function outliers = identify_outliers(X, yval)
    % Estimarea valorilor medii și a varianțelor pentru fiecare caracteristică (coloană) din 'X'
    [mean_values, variances] = estimate_gaussian(X);
    % Calcularea probabilităților pentru fiecare punct de date în 'X' folosind distribuția gaussiană multivariată
    probabilities = multivariate_gaussian(X, mean_values, variances);
    % Determinarea pragului optim 'epsilon', scorului F1, preciziei și recall-ului folosind setul de valori de validare 'yval' și probabilitățile calculate
    [epsilon, F1, precision, recall] = optimal_threshold(yval, probabilities);
    % Identificarea outlierilor ca fiind punctele de date pentru care probabilitatea este mai mică decât pragul 'epsilon'
    outliers = find(probabilities < epsilon);
endfunction