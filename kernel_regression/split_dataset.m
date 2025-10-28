function [X_train, y_train, X_pred, y_pred] = split_dataset(X, y, percentage)
  % Imparte setul de date in set de antrenare si set de testare
  % X este matricea de date, y este vectorul de etichete, iar
  % Percentage este procentul de date care vor fi folosite pentru antrenare
  % % Nucleul polinomial este calculat ca (x * y' + 1)^d % x și y sunt vectorii de intrare, iar d este gradul polinomului
  total_data_points = size(X, 1);
  num_train = round(percentage * total_data_points);

  % Impartirea setului de date
  X_train = X(1:num_train, :);
  y_train = y(1:num_train, :);

  X_pred = X(num_train+1:end, :);
  y_pred = y(num_train+1:end, :);
endfunction
