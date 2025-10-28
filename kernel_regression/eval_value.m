function pred = eval_value(x, X, f, f_param, a)
    % Initializeaza predictia cu 0
    pred = 0;
    % Parcurge toate exemplele de antrenare
    for i = 1:size(X, 1)
        % Calculeaza kernelul intre x si fiecare exemplu de antrenare
        k = f(x, X(i, :), f_param);
        % Aduna la predictie produsul dintre coeficientul a si kernel
        pred = pred + a(i) * k;
    end
endfunction
