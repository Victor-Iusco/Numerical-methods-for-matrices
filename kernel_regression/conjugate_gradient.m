function [x] = conjugate_gradient(A, b, x0, tol, max_iter)
    % Calcularea reziduului inițial
    r = b - A * x0;
    % Inițializarea direcției de căutare cu reziduul inițial
    v = r;
    % Inițializarea soluției cu valoarea inițială
    x = x0;
    % Pătratul toleranței
    tol_squared = tol^2;
    % Contorul de iterații
    k = 0;
    % Bucle care se execută până când numărul maxim de iterații este atins sau norma reziduului este mai mică decât toleranța
    while k < max_iter && (r' * r) > tol_squared
        % Calcularea produsului dintre direcția de căutare și matricea A
        t = (v' * A * v);
        % Dacă produsul este zero, se întrerupe bucla
        if t == 0
            break;
        end
        % Calcularea pasului de căutare
        alpha = (r' * r) / t;
        % Actualizarea soluției
        x = x + alpha * v;
        % Calcularea noului reziduu
        r_new = r - alpha * A * v;
        % Calcularea coeficientului de scalare pentru direcția de căutare
        s = (r_new' * r_new) / (r' * r);
        % Actualizarea direcției de căutare
        v = r_new + s * v;
        % Actualizarea reziduului
        r = r_new;
        % Incrementarea contorului de iterații
        k = k + 1;
    end
endfunction