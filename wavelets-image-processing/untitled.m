% Script de démonstration : Décomposition et reconstruction Haar
% Affichage des coefficients de décomposition Haar

clear all; close all;

% Exemple 1 : Simple signal
disp('=== Exemple 1 : Signal simple ===');
f_J = [1, 2, 3, 4];
[C, D] = decomp_haar(f_J);

disp('Signal original :');
disp(f_J);
disp('Coefficients d''approximation :');
disp(C);
disp('Coefficients de détails :');
disp(D);

% Reconstruction
f_reconstructed = reconstruction_haar(C, D);
disp('Signal reconstruit :');
disp(f_reconstructed);

% Exemple 2 : Image
disp(' ');
disp('=== Exemple 2 : Traitement d''image ===');

% Charger et afficher l'image
A = read_image('cameraman.png');

% Décomposition Haar sur les lignes
figure;
subplot(2,2,1);
imshow(A);
title('Image originale');

% Note : La décomposition Haar 1D sur images nécessite une approche 2D
% Ici, exemple avec décomposition simple sur dimension 1D
if size(A,2) >= 4 && ispow2(size(A,2))
    % Prendre la première ligne comme exemple
    row = A(1, :);
    [C_row, D_row] = decomp_haar(row);
    
    subplot(2,2,2);
    imshow(row, []);
    title('Première ligne');
    colorbar;
    
    subplot(2,2,3);
    imshow(C_row(end,:), []);
    title('Approximations Haar');
    colorbar;
    
    subplot(2,2,4);
    imshow(D_row(end,:), []);
    title('Détails Haar');
    colorbar;
end

disp('Décomposition et visualisation réussies!');

