function retval = polynomial_kernel(x, y, d)
  % Nucleul polinomial este calculat ca (x * y' + 1)^d
  % x și y sunt vectorii de intrare, iar d este gradul polinomului
  retval = (1 + y * x')^d;
endfunction
