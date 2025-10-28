function tokens = split_input (filePath)
  % Deschide fișierul
  fid = fopen(filePath, 'r');
  % Citește cuvintele din fișier
  rough_tokens = textscan(fid, '%s'){1,1};
  tokens = {};
  for tok_ind = 1:size(rough_tokens)(1)
    tok = rough_tokens{tok_ind};
    % Ignoră cuvintele goale
    if size(tok)(2) == 0
      continue
    endif
    % Adaugă cuvintele cu un singur caracter
    if size(tok)(2) == 1
      tokens{end+1} = tok;
      continue
    endif
    % Separă și adaugă punctuația de la începutul cuvântului
    if punctuation(tok(1))
      tokens{end+1} = tok(1:1);
      tokens{end+1} = tok(2:end);
    % Separă și adaugă punctuația de la sfârșitul cuvântului
    elseif punctuation(tok(end))
      tokens{end+1} = tok(1:end-1);
      tokens{end+1} = tok(end:end);
    % Adaugă cuvântul dacă nu are punctuație la început sau la sfârșit
    else
      tokens{end+1} = tok;
    endif
  endfor
  % Transpune lista de token-uri pentru a avea un format de coloană
  tokens = tokens';
endfunction