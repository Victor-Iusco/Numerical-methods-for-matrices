function retval = k_secv_idx(distinct_k_sec)
  % K_SECV_IDX creează un dicționar care asociază fiecare secvență unică k la un index

  % Intrare:
  % distinct_k_sec - Un array de celule de secvențe k unice, sortate

  % Ieșire:
  % retval - Un obiect containers.Map care asociază fiecare secvență k la un index unic
  % Generează un vector cu indicii fiecărui element din distinct_k_sec
  indices = 1:length(distinct_k_sec);

  % Construiește un obiect containers.Map care asociază fiecare secvență k la un index unic
  retval = containers.Map(distinct_k_sec, num2cell(indices));
endfunction
