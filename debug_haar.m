% Debug du problème Haar
clear all;

addpath('wavelets-image-processing');

disp('=== Debugging Haar ===');

try
    f = [1, 2, 3, 4];
    disp(['Signal original: ' num2str(f)]);
    
    % Tester decomp_haar
    disp('Appel de decomp_haar...');
    [C, D] = decomp_haar(f);
    
    disp(['C size: ' num2str(size(C))]);
    disp(['D size: ' num2str(size(D))]);
    disp('Décomposition OK');
    
    % Tester reconstruction_haar
    disp('Appel de reconstruction_haar...');
    f_rec = reconstruction_haar(C, D);
    
    disp(['Reconstruction: ' num2str(f_rec)]);
    error_val = norm(f - f_rec);
    disp(['Erreur: ' num2str(error_val)]);
    
    if error_val < 1e-10
        disp('✓ Haar Test PASSED');
    else
        disp(['✗ Erreur recalage trop élevée: ' num2str(error_val)]);
    end
    
catch ME
    disp(['✗ ERREUR: ' ME.message]);
    disp(['Stack: ' ME.stack(1).file ' ligne ' num2str(ME.stack(1).line)]);
end
