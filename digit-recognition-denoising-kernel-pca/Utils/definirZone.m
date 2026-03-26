function [mat] = definirZone(matIn)
    % DEFINIRZONE - Supprime les bordures blanches d'une matrice
    % Élimine les lignes et colonnes entièrement blanches (valeur = 1)
    % autour du contenu du chiffre.
    %
    % Entrée:
    %   matIn : matrice d'entrée
    % Sortie:
    %   mat : matrice avec bordures supprimées
    
    mat = matIn;
    
    % Supprimer les bordures supérieures (lignes blanches)
    bool = 1;
    while bool
        if isempty(mat) || size(mat, 1) == 0
            break;
        end
        % Vérifier si la première ligne est toute blanche
        bool = all(mat(1, :) == 1);
        if bool
            mat(1, :) = [];
        end
    end
    
    % Supprimer les bordures inférieures (lignes blanches)
    bool = 1;
    while bool
        if isempty(mat) || size(mat, 1) == 0
            break;
        end
        % Vérifier si la dernière ligne est toute blanche
        bool = all(mat(end, :) == 1);
        if bool
            mat(end, :) = [];
        end
    end
    
    % Supprimer les bordures droites (colonnes blanches)
    bool = 1;
    while bool
        if isempty(mat) || size(mat, 2) == 0
            break;
        end
        % Vérifier si la dernière colonne est toute blanche
        bool = all(mat(:, end) == 1);
        if bool
            mat(:, end) = [];
        end
    end
    
    % Supprimer les bordures gauches (colonnes blanches)
    bool = 1;
    while bool
        if isempty(mat) || size(mat, 2) == 0
            break;
        end
        % Vérifier si la première colonne est toute blanche
        bool = all(mat(:, 1) == 1);
        if bool
            mat(:, 1) = [];
        end
    end
    
end

