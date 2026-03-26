function [f_reconstructed] = reconstruction_haar(C, D)
    % Reconstruit le signal original à partir des coefficients Haar
    % C : matrice des coefficients d'approximation
    % D : matrice des coefficients de détails
    % f_reconstructed : signal original reconstruit
    
    [J_plus_1, ~] = size(C);
    J = J_plus_1 - 1;
    
    % Initialiser la matrice de reconstruction
    f_rec = C;
    
    % Reconstruction progressive des coefficients
    for j = 1:J
        % À chaque niveau, nous recombinons les coefficients d'approx et les détails
        for k = 1:2^(j-1)
            % Récupérer les coeff du niveau j
            c = f_rec(j, k);
            d = D(j, k);
            
            % Reconstruire à partir des deux coefficients du niveau j+1
            f_rec(j+1, 2*k-1) = (c + d) / sqrt(2);
            f_rec(j+1, 2*k) = (c - d) / sqrt(2);
        end
    end
    
    % Le signal reconstruit est à la ligne J+1
    f_reconstructed = f_rec(J+1, :);
end

