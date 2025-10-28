% Definirea funcției care primește două vectori: 'predictions' și 'truths'
function [false_positives, false_negatives, true_positives] = check_predictions(predictions, truths)
  % Calcularea numărului de adevărați pozitivi: cazurile în care atât predicția cât și adevărul sunt 1
  true_positives = sum((predictions == 1) & (truths == 1));
  % Calcularea numărului de falsi pozitivi: cazurile în care predicția este 1, dar adevărul este 0
  false_positives = sum((predictions == 1) & (truths == 0));
  % Calcularea numărului de falsi negativi: cazurile în care predicția este 0, dar adevărul este 1
  false_negatives = sum((predictions == 0) & (truths == 1));
endfunction