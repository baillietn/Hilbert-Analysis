% Générateur d'Images de Test - Création de chiffres pour test
% Utilise ce script si les images test ne sont pas disponibles

clear all; close all; clc;

disp('================================================================');
disp('   Générateur d''Images de Test - Hilbert Analysis');
disp('================================================================');
disp(' ');

%% Configuration
testDir = 'digit-recognition-denoising-kernel-pca';
digits_to_create = [1, 2, 3, 4, 5, 9];
img_size = 256;  % Résolution de base
final_size = 16; % Taille finale après redimensionnement

disp('Génération d''images de test');
disp(' ');

%% Créer chaque image de test
for digit = digits_to_create
    % Créer l'image synthétique
    img = createDigitImage(digit, img_size);
    
    % Ajouter du bruit et des déformations pour réalisme
    img = img + 0.05 * randn(size(img));
    img = max(0, min(1, img));
    
    % Redimensionner à la taille finale
    img_resized = imresize(img, [final_size, final_size]);
    
    % Convertir en uint8 pour compatibilité JPEG
    img_uint8 = uint8(img_resized * 255);
    
    % Sauvegarder
    if digit == 9
        filename = fullfile(testDir, 'test9.jpg');
    else
        filename = fullfile(testDir, ['test' num2str(digit) '.jpg']);
    end
    
    imwrite(img_uint8, filename);
    disp(['✓ Créé : ' filename]);
end

disp(' ');
disp('================================================================');
disp('   Génération Complète');
disp('================================================================');
disp('Images de test créées avec succès!');
disp('Prêt pour : Reconnaissance_chiffre.m');
disp(' ');

%% Fonction : Créer une image de chiffre
function img = createDigitImage(digit, size)
    % Crée une image nette d'un chiffre
    % digit : 1-5 ou 9
    % size : résolution de l'image
    
    img = ones(size, size);  % Fond blanc
    center = size / 2;
    
    % Épaisseur du trait
    thickness = max(2, size / 20);
    
    switch digit
        case 1  % Trait vertical avec serif
            % Trait principal
            img(center-size/8:center+size/8, center-thickness/2:center+thickness/2) = 0;
            
        case 2  % Forme S
            % Haut : arc
            [X, Y] = meshgrid(1:size, 1:size);
            top_arc = ((X - center).^2 + (Y - center/2).^2 < (size/4)^2);
            img(top_arc) = 0;
            % Bas : arc inverse
            bottom_arc = ((X - center).^2 + (Y - 3*center/2).^2 < (size/4)^2);
            img(bottom_arc) = 0;
            
        case 3  % Deux arcs (C)
            [X, Y] = meshgrid(1:size, 1:size);
            dist = (X - center).^2 + (Y - center).^2;
            arc = (dist < (size/3)^2) & (dist > (size/4)^2) & (X > center - size/6);
            img(arc) = 0;
            
        case 4  % Angles ouverts asymétriques
            [X, Y] = meshgrid(1:size, 1:size);
            % Haut à gauche vers bas à droite
            line1 = abs((Y - Y(1,1)) - (X - X(1,1)) * 1.5) < thickness;
            % Haut horizontal
            line2 = abs(Y - center/2) < thickness;
            img(line1 | line2) = 0;
            
        case 5  % Forme carrée avec crochet
            % Créer la grille pour ce cas
            [X, Y] = meshgrid(1:size, 1:size);
            % Carré principal
            square = (abs(X - center) < size/6) & (abs(Y - center) < size/5);
            % Crochet
            hook = (abs(X - (center + size/6)) < thickness) & ...
                   (Y > center - size/6) & (Y < center + size/6);
            img(square | hook) = 0;
            
        case 9  % Cercle avec queue
            [X, Y] = meshgrid(1:size, 1:size);
            dist_center = sqrt((X - center).^2 + (Y - center/2).^2);
            % Cercle
            circle = (dist_center < size/5) & (dist_center > size/5 - thickness);
            % Queue (trait vertical)
            tail = (abs(X - center) < thickness) & (Y > center);
            img(circle | tail) = 0;
    end
end
