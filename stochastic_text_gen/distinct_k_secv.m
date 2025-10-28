function unique_cell_array = distinct_k_secv (cell_array)
  % TODO: Gaseste toate secventele de lungime k care apar in cell_array
  % Secventele K sunt de forma cell_array(i), cell_array(i+1), ..., cell_array(i+k-1)
  % functia o sa arate exact ca distinct_k, doar ca o sa returneze un cell array
  sorted_cell_array = sort(cell_array);
  unique_cell_array = unique(sorted_cell_array, 'stable');
endfunction
