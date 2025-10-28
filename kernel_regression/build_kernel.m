function [K] = build_kernel(X, f, f_param)
  % Ia numarul de linii din X
  n = size(X, 1);
  % Initializeaza matricea kernelului cu 0
  K = zeros(n, n);
  % Umple matricea kernelului
  for i = 1:n
    for j = 1:n
      % Cheama functia f cu parametrii corespunzatori
      K(i, j) = f(X(i, :), X(j, :), f_param);
    endfor
  endfor
endfunction
