% Gestionnaire de Données - Génération et validation des data files
% Utilise ce script pour préparer les données manquantes

clear all; close all; clc;

disp('================================================================');
disp('   Gestionnaire de Données - Hilbert Analysis');
disp('================================================================');
disp(' ');

%% Configuration
dataDir = 'digit-recognition-denoising-kernel-pca/Data';
digitSize = 28;  % Taille des chiffres en pixels

%% Vérification des données existantes
disp('--- Vérification des Fichiers de Données ---');

required_files = {'D1.mat', 'D2.mat', 'D3.mat', 'D4.mat', 'D5.mat'};
missing_files = {};

for i = 1:length(required_files)
    filepath = fullfile(dataDir, required_files{i});
    if isfile(filepath)
        disp(['✓ ' required_files{i} ' trouvé']);
    else
        disp(['✗ ' required_files{i} ' manquant']);
        missing_files{end+1} = required_files{i};
    end
end

disp(' ');
disp(['Total : ' num2str(length(required_files) - numel(missing_files)) '/' num2str(length(required_files)) ' fichiers présents']);

%% Generation de données de test si manquantes
if ~isempty(missing_files)
    disp(' ');
    disp('--- Génération de Données Synthétiques ---');
    
    response = questdlg(...
        'Générer des données synthétiques pour les fichiers manquants?', ...
        'Données Manquantes', ...
        'Oui', 'Non', 'Oui');
    
    if strcmp(response, 'Oui')
        for i = 1:5
            filepath = fullfile(dataDir, ['D' num2str(i) '.mat']);
            
            if ~isfile(filepath)
                disp(['Génération de D' num2str(i) '.mat...']);
                
                % Générer des données synthétiques
                % Chaque colonne = un exemple de chiffre
                nSamples = 100;  % 100 exemples par chiffre
                D = generateSyntheticDigits(i, nSamples, digitSize);
                
                % Créer le nom de variable correct
                var_name = ['D' num2str(i)];
                eval([var_name ' = D;']);
                
                % Sauvegarder
                save(filepath, var_name);
                disp(['  Sauvegardé : ' filepath]);
            end
        end
        
        disp('✓ Données synthétiques générées');
        
        % Vérifier à nouveau
        disp(' ');
        disp('--- Vérification Finale ---');
        for i = 1:5
            filepath = fullfile(dataDir, ['D' num2str(i) '.mat']);
            if isfile(filepath)
                disp(['✓ D' num2str(i) '.mat']);
            end
        end
        
    else
        disp('Génération annulée.');
        disp(' ');
        disp('Pour obtenir les données réelles :');
        disp('1. Télécharger MNIST dataset');
        disp('2. Convertir en format MATLAB (.mat)');
        disp('3. Nommer : D1.mat, D2.mat, ..., D5.mat');
        disp('4. Placer dans : digit-recognition-denoising-kernel-pca/Data/');
    end
end

%% Vérifier les images de test
disp(' ');
disp('--- Vérification Images de Test de Reconnaissance ---');

testDir = 'digit-recognition-denoising-kernel-pca';
test_images = {'test1.jpg', 'test2.jpg', 'test3.jpg', 'test4.jpg', 'test5.jpg', 'test9.jpg'};
missing_images = {};

for i = 1:length(test_images)
    filepath = fullfile(testDir, test_images{i});
    if isfile(filepath)
        disp(['✓ ' test_images{i} ' trouvé']);
    else
        disp(['✗ ' test_images{i} ' manquant']);
        missing_images{end+1} = test_images{i};
    end
end

if ~isempty(missing_images)
    disp(' ');
    disp('Note : Images de test manquantes');
    disp('Pour récupérer les images de test :');
    disp('1. Utiliser des chiffres manuscrits (MNIST, notMNIST)');
    disp('2. Convertir en JPG 16x16 pixels');
    disp('3. Placer dans digit-recognition-denoising-kernel-pca/');
    disp(' ');
    disp('Ou générer automatiquement avec : generateTestImages.m');
end

%% Résumé
disp(' ');
disp('================================================================');
disp('   RÉSUMÉ');
disp('================================================================');

disp(' ');
disp('✓ Fichiers de données (D*.mat)');
if isempty(missing_files)
    disp('  Tous présents');
else
    disp(['  ' num2str(numel(missing_files)) ' générés synthétiquement']);
end

disp(' ');
disp('Images de test');
if isempty(missing_images)
    disp('  ✓ Toutes présentes');
else
    disp(['  ⚠ ' num2str(numel(missing_images)) ' manquantes']);
end

disp(' ');
disp('Prêt à exécuter Reconnaissance_chiffre.m');
disp(' ');

%% Fonction auxiliaire : Générer des chiffres synthétiques
function D = generateSyntheticDigits(digit, nSamples, imgSize)
    % Génère des versions synthétiques d'un chiffre
    % digit : 1-5 ou 9
    % nSamples : nombre d'exemples à générer
    % imgSize : taille de l'image (28x28 par défaut)
    
    D = zeros(imgSize * imgSize, nSamples);
    
    for k = 1:nSamples
        % Créer une image synthétique du chiffre
        img = createSyntheticDigitImage(digit, imgSize);
        D(:, k) = img(:);
    end
end

function img = createSyntheticDigitImage(digit, size)
    % Crée une image synthétique simple d'un chiffre
    
    img = zeros(size, size);
    center = size / 2;
    radius = size / 3;
    
    % Ajouter du bruit pour créer des variations
    noise = 0.1 * randn(size, size);
    
    % Créer une forme de base
    [X, Y] = meshgrid(1:size, 1:size);
    dist = sqrt((X - center).^2 + (Y - center).^2);
    
    % Utiliser la distance pour créer une forme
    base_shape = exp(-(dist.^2) / (2 * radius^2));
    
    % Ajouter des variations selon le chiffre
    switch digit
        case 1  % Trait vertical
            img(:, center) = 1;
        case 2  % S-shape
            img = base_shape + 0.3 * sin(X / 3);
        case 3  % Spirale
            img = base_shape + 0.2 * cos(Y / 3);
        case 4  % Triangle
            [X, Y] = meshgrid(1:size, 1:size);
            img = max(0, 1 - abs(X - center) / (size/3) - abs(Y - center) / (size/4));
        case 5  % Carré
            img = (abs(X - center) < size/6) & (abs(Y - center) < size/6);
        case 9  % Cercle
            img = (dist < radius) & (dist > radius - 2);
    end
    
    % Ajouter du bruit et normaliser
    img = img + 0.05 * abs(noise);
    img = max(0, min(1, img));  % Clip to [0, 1]
end
