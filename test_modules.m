% Script de Test - Vérification que tous les modules fonctionnent
% Lance les projets de manière autonome pour validation

clear all; close all; clc;

disp('================================================================');
disp('   HILBERT ANALYSIS - Test des Modules');
disp('================================================================');

%% Configuration de base
test_results = struct();

%% Test 1 : Ondelettes Haar
disp(' ');
disp('--- Test 1 : Décomposition Haar ---');
try
    cd('wavelets-image-processing');
    
    % Test simple
    f = [1, 2, 3, 4];
    [C, D] = decomp_haar(f);
    f_rec = reconstruction_haar(C, D);
    
    % Vérifier la reconstruction
    error = norm(f - f_rec);
    if error < 1e-10
        disp('✓ Décomposition/Reconstruction Haar : OK');
        test_results.haar = true;
    else
        disp(['✗ Erreur de reconstruction : ' num2str(error)]);
        test_results.haar = false;
    end
    
    % Tester read_image
    if isfile('cameraman.png')
        img = read_image('cameraman.png');
        disp('✓ Chargement image : OK');
    else
        disp('⚠ Fichier cameraman.png non trouvé');
    end
    
    close all;
    cd('..');
    
catch ME
    disp(['✗ Erreur Wavelets : ' ME.message]);
    test_results.haar = false;
    cd('..');
end

%% Test 2 : Kernels pour Kernel PCA
disp(' ');
disp('--- Test 2 : Kernels ---');
try
    cd('digit-recognition-denoising-kernel-pca/Utils');
    
    x = rand(10, 1);
    y = rand(10, 1);
    
    % Test kernel exponentiel
    k_exp = exp_kernel(x, y, 1);
    if k_exp > 0 && k_exp <= 1
        disp('✓ Kernel exponentiel : OK');
        test_results.exp_kernel = true;
    else
        disp(['✗ Kernel exponentiel : valeur ' num2str(k_exp)]);
        test_results.exp_kernel = false;
    end
    
    % Test kernel polynomial
    k_poly = poly_kernel(x, y, 2);
    if isreal(k_poly)
        disp('✓ Kernel polynomial : OK');
        test_results.poly_kernel = true;
    else
        disp('✗ Kernel polynomial : erreur');
        test_results.poly_kernel = false;
    end
    
    cd('../..');
    
catch ME
    disp(['✗ Erreur Kernels : ' ME.message]);
    test_results.exp_kernel = false;
    test_results.poly_kernel = false;
    cd('../..');
end

%% Test 3 : Fonctions utilitaires
disp(' ');
disp('--- Test 3 : Fonctions Utilitaires ---');
try
    cd('digit-recognition-denoising-kernel-pca/Utils');
    
    % Test densité
    M = rand(10, 10);
    d = densite(M, 1, 1, 5, 5);
    if d >= 0 && d <= 1
        disp('✓ Fonction densité : OK');
        test_results.densite = true;
    else
        disp(['✗ Densité : valeur ' num2str(d)]);
        test_results.densite = false;
    end
    
    cd('../..');
    
catch ME
    disp(['✗ Erreur Utilitaires : ' ME.message]);
    test_results.densite = false;
    cd('../..');
end

%% Résumé
disp(' ');
disp('================================================================');
disp('   RÉSUMÉ DES TESTS');
disp('================================================================');

total = 0;
passed = 0;

fields = fieldnames(test_results);
for i = 1:length(fields)
    test_name = fields{i};
    result = test_results.(test_name);
    total = total + 1;
    if result
        passed = passed + 1;
        status = '✓';
    else
        status = '✗';
    end
    disp([status ' ' test_name]);
end

percentage = (passed / total) * 100;
disp(' ');
disp(['Tests passés : ' num2str(passed) '/' num2str(total) ' (' num2str(percentage, '%.1f') '%)']);

if passed == total
    disp('✓ Tous les modules sont fonctionnels!');
    disp(' ');
    disp('Vous pouvez maintenant exécuter :');
    disp('  - digit-recognition-denoising-kernel-pca/Reconnaissance_chiffre');
    disp('  - wavelets-image-processing/demo_haar');
else
    disp('⚠ Certains modules nécessitent une correction');
end

disp('================================================================');
