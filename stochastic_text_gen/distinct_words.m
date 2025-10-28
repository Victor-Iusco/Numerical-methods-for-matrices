function retval = distinct_words (tokens)
  % TODO: Gaseste secventele unice de cuvinte din tokens
  sorted_tokens = sort(tokens);
  retval = unique(sorted_tokens);
endfunction
