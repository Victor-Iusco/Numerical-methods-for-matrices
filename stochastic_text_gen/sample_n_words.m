function retval = sample_n_words(text, word_set, kscv_set, k, stoch, n)
  % Initializarea textului generat
  retval = text;

  % Loop care generează n cuvinte
  for i = 1:n
    % Obținerea ultimelor k cuvinte din text
    current_k_sequence = strsplit(retval)(end-min(k, length(strsplit(retval)))+1:end);
    current_k_sequence = strjoin(current_k_sequence, ' ');

    % Obținerea probabilităților pentru următorul cuvânt
    probs = sample_next_word(current_k_sequence, word_set, kscv_set, k, stoch);

    % Alegerea următorului cuvânt
    if any(probs)
      next_word = randsample(word_set, 1, true, probs);
    else
      next_word = '';  % Dacă nu există niciun cuvânt următor, se încheie generarea
    end

    % Adăugarea cuvântului la text
    if ~isempty(next_word)
      retval = [retval, ' ', next_word];
    end
  end
endfunction

function word = randsample(set, num_samples, replace, weights)
  % Funcție care alege un cuvânt dintr-un set de cuvinte
  cumulative_weights = cumsum(weights);
  sample = rand() * cumulative_weights(end);
  word = set{find(cumulative_weights >= sample, 1)};
endfunction
