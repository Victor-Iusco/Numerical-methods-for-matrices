% Definirea funcției k_secv care generează secvențe de lungime k dintr-un array
function B = k_secv(A, k)
  % Calcularea numărului de secvențe care pot fi generate
  n = size(A, 1) - k;
  % Inițierea buclei care parcurge array-ul
  for i = 1 : n
    % Crearea secvenței de lungime k și adăugarea acesteia în array-ul B
    B{i, 1} = strjoin(A(i : i + k - 1));
  end
endfunction