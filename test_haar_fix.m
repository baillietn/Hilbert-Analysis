% Test Haar après correction
clear all;
addpath('wavelets-image-processing');

disp('=== Test Haar Corrigé ===');

% Test 1 : Signal simple
f = [1, 2, 3, 4];
disp(['Signal original: ' num2str(f)]);

try
    [C, D] = decomp_haar(f);
    disp('✓ Décomposition réussie');
    
    disp(['  C (approximation):']);
    disp(C);
    disp(['  D (détails):']);
    disp(D);
    
    f_rec = reconstruction_haar(C, D);
    disp(['Reconstruction: ' num2str(f_rec)]);
    
    error_val = norm(f - f_rec);
    disp(['Erreur de reconstruction: ' num2str(error_val)]);
    
    if error_val < 1e-10
        disp('✓ TEST HAAR PASSED');
    else
        disp(['✗ Erreur trop élevée: ' num2str(error_val)]);
    end
    
catch ME
    disp(['✗ ERREUR: ' ME.message]);
    stack = dbstack;
    for i = 1:length(stack)
        fprintf('  %s ligne %d\n', stack(i).file, stack(i).line);
    end
end
