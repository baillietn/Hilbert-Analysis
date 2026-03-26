% Quick validation de la syntaxe MATLAB
clear all;

files_to_check = {
    'digit-recognition-denoising-kernel-pca/Utils/definirZone.m'
    'wavelets-image-processing/reconstruction_haar.m'
    'generate_test_images.m'
    'digit-recognition-denoising-kernel-pca/Reconnaissance_chiffre.m'
};

disp('=== Vérification de la Syntaxe ===');
for i = 1:length(files_to_check)
    file = files_to_check{i};
    try
        % Essayer de lire et compiler la fonction
        [fid, msg] = fopen(file, 'r');
        if fid > 0
            % Lire le fichier
            content = fread(fid, '*char')';
            fclose(fid);
            
            % Vérifier la structure de base (pour les fonctions)
            if contains(content, 'function')
                % Compter les END et FOR/IF/WHILE
                num_for = length(strfind(content, 'for '));
                num_if = length(strfind(content, 'if '));
                num_while = length(strfind(content, 'while '));
                num_end = length(strfind(content, 'end'));
                expected_ends = num_for + num_if + num_while;
                
                if num_end >= expected_ends
                    disp(['✓ ' file ' OK']);
                else
                    disp(['⚠ ' file ' - Possibles END manquants']);
                end
            else
                disp(['✓ ' file ' OK']);
            end
        else
            disp(['✗ ' file ' - Fichier non trouvé']);
        end
    catch e
        disp(['✗ ' file ' - Erreur: ' e.message]);
    end
end

disp(' ');
disp('Vérification du chargement des fonctions...');

% Ajouter les chemins
addpath('digit-recognition-denoising-kernel-pca');
addpath('digit-recognition-denoising-kernel-pca/Utils');
addpath('wavelets-image-processing');

try
    % Tester les fonctions critiques
    x = [1; 2; 3; 4];
    [C, D] = decomp_haar(x);
    f_rec = reconstruction_haar(C, D);
    disp('✓ Fonctions Haar chargées avec succès');
catch e
    disp(['✗ Erreur Haar: ' e.message]);
end

disp(' ');
disp('=== Tests Complétés ===');
