function probs = sample_next_word (text, words_idx, k_secv_idx, k, stoch)
  % returnează probabilitățile scalate sau nescalate (linia matricei stocastice) corespunzătoare ultimei secvențe k din text
  probs = [];

  % Extrage ultimele k cuvinte din text pentru a forma cea mai recentă secvență k
  latest_k_words = strsplit(text){end-k+1:end};
  latest_k_sequence = strjoin(latest_k_words, '');

  % Caută secvența k în dicționar pentru a-i găsi indexul
  if isKey(k_secv_idx, latest_k_sequence)
    k_secv_index = k_secv_idx(latest_k_sequence);

    % Preia probabilitățile corespunzătoare din matricea stocastică
    probs = stoch(k_secv_index, :);
  else
    % Dacă secvența k nu este găsită, returnează un rând de zerouri
    probs = zeros(1, length(words_idx.keys()));
  end
endfunction