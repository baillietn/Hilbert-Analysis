function [C, D] = decomp_haar(f_J)
    % Décomposition en ondelettes de Haar
    % f_J : signal d'entrée (longueur 2^J)
    % C : coefficients d'approximation aux différents niveaux
    % D : coefficients de détails aux différents niveaux
    
    n = length(f_J);
    J = log2(n);
    
    if abs(J - round(J)) > 1e-10
        error('La longueur du signal doit être une puissance de 2');
    end
    J = round(J);
    
    C = zeros(J+1, n);
    C(J+1, :) = f_J;
    
    % Calcul des coefficients d'approximation
    for j = J:-1:1
        % À chaque niveau j, nous avons 2^(j-1) coefficients
        for k = 1:2^(j-1)
            C(j, k) = (C(j+1, 2*k-1) + C(j+1, 2*k)) / sqrt(2);
        end
    end

    % Calcul des coefficients de détails
    D = zeros(J, n);
    for j = J:-1:1
        % À chaque niveau j, nous avons 2^(j-1) coefficients de détails
        for k = 1:2^(j-1)
            D(j, k) = (C(j+1, 2*k-1) - C(j+1, 2*k)) / sqrt(2);
        end
    end
end

