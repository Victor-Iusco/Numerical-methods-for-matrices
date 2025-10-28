% Definirea funcției care generează o matrice stocastică
function retval = stochastic_matrix(k_secv_corpus, corpus_words, words_set, k_secv_set, k)
  % Inițializarea matricei cu zerouri
  retval = zeros(length(k_secv_set), length(words_set));
  % Parcurgerea secvențelor de lungime k din corpus
  for i = 1:length(k_secv_corpus)
    % Extrage secvența curentă
    k_secv = k_secv_corpus{i};
    % Găsește indexul secvenței în setul de secvențe
    k_secv_index = lookup (k_secv_set, k_secv);
    % Extrage cuvântul care urmează după secvența curentă
    next_word = corpus_words{i + k};
    % Găsește indexul cuvântului în setul de cuvinte
    next_word_index = lookup (words_set, next_word);
    % Incrementează numărul de apariții ale perechii (secvență, cuvânt) în matrice
    retval(k_secv_index, next_word_index) = retval(k_secv_index, next_word_index) + 1;
  endfor
endfunction