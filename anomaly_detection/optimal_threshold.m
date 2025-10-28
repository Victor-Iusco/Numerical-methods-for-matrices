% Definirea funcției care determină pragul optim pentru identificarea outlierilor
function [best_epsilon, best_F1, associated_precision, associated_recall] = optimal_threshold(truths, probabilities)
  % Inițializarea celor mai bune valori pentru epsilon și F1
  best_F1 = 0;
  best_epsilon = 0;
  % Calcularea dimensiunii pasului pentru a parcurge intervalul de probabilități
  stepsize = (max(probabilities) - min(probabilities)) / 1000;
  % Parcurgerea intervalului de probabilități cu pasul calculat
  for epsilon = min(probabilities):stepsize:max(probabilities)
    % Obținerea predicțiilor ca fiind cazurile în care probabilitatea este mai mică decât epsilon
    predictions = (probabilities < epsilon);
    % Calcularea numărului de adevărați pozitivi, falși pozitivi și falși negativi
    [false_positives, false_negatives, true_positives] = check_predictions(predictions, truths);
    % Calcularea preciziei și a recall-ului
    precision = true_positives / (true_positives + false_positives);
    recall = true_positives / (true_positives + false_negatives)
    % Calcularea scorului F1
    F1 = (2 * precision * recall) / (precision + recall);
    % Actualizarea celor mai bune valori pentru epsilon și F1 dacă scorul F1 curent este mai bun
    if F1 > best_F1
      best_F1 = F1;
      best_epsilon = epsilon;
      associated_precision = precision;
      associated_recall = recall;
    endif
  endfor
endfunction