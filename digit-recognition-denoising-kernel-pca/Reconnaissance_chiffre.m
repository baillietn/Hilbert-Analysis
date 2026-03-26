% Ce programme est le script principal permettant d'illustrer
% un algorithme de reconnaissance de chiffres.

% Nettoyage de l'espace de travail
clear all; close all;

% Repertories contenant les donnees et leurs lectures
addpath('Data');
addpath('Utils')

rng('shuffle')


% Bruit
sig0=0.2;

%tableau des csores de classification
% intialisation aléatoire pour affichage
r=rand(6,5);
r2=rand(6,5);

for k=1:5
% Definition des donnees
file=['D' num2str(k)]

% Recuperation des donnees
disp('Generation de la base de donnees');
sD=load(file);
D=sD.(file);
%

% Bruitage des données
Db= D+sig0*randn(size(D));


%%%%%%%%%%%%%%%%%%%%%%%
% Analyse des donnees 
%%%%%%%%%%%%%%%%%%%%%%%
disp('PCA : calcul du sous-espace');

%%%%%%%%%%%%%%%%%%%%%%%%% TO DO %%%%%%%%%%%%%%%%%%

Dc = mean(Db,2);
Dcc = Db-Dc;
n = size(D,2);
sigma = 1/n * (Dcc*Dcc');
[~,Di,U] = eig(sigma);
diag_vect = diag(Di);
[~,tri]=sort(diag_vect,'descend');
new_Di = Di(:,tri);
new_U = U(:,tri);


e = 0.01;
i = 1;
while e > (1- sqrt(new_Di(i,i)/new_Di(1,1)))
    i = i+1;
end


Base_k = new_U(:,1:i);


%%%%%%%%%%%%%%%%%%%%%%%%% FIN TO DO %%%%%%%%%%%%%%%%%%

disp('kernel PCA : calcul du sous-espace');
%%%%%%%%%%%%%%%%%%%%%%%%% TO DO %%%%%%%%%%%%%%%%%%
t = size(D,2);
K = zeros(t,t);
sigma = 1;

un_N = (1/t) * ones(t,t);

for i=1:t
  for j=1:t
    K(i,j) = exp_kernel(D(:,i),D(:,j),sigma);
  end
end

Kc = K - un_N*K - K*un_N + un_N*K*un_N;

[~,D,U] = eig(Kc);
diag_K= diag(D);
[diag_K, ind] = sort(diag_K, 'descend');
U = U(:,ind);

alpha = (1/sqrt(diag_K)).*U;

epsilon = 0.1;
i = 1;
while e > (1- sqrt(diag_K(i)/diag_K(1)))
  i = i+1;
end



%%%%%%%%%%%%%%%%%%%%%%%%% FIN TO DO %%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Reconnaissance de chiffres
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 % Lecture des chiffres à reconnaitre
 disp('test des chiffres :');
 tes(:,1) = importerIm('test1.jpg',1,1,16,16);
 tes(:,2) = importerIm('test2.jpg',1,1,16,16);
 tes(:,3) = importerIm('test3.jpg',1,1,16,16);
 tes(:,4) = importerIm('test4.jpg',1,1,16,16);
 tes(:,5) = importerIm('test5.jpg',1,1,16,16);
 tes(:,6) = importerIm('test9.jpg',1,1,16,16);


 for tests=1:6

    % Bruitage
    tes(:,tests)=tes(:,tests)+sig0*randn(length(tes(:,tests)),1);
    
    % Classification depuis ACP
     %%%%%%%%%%%%%%%%%%%%%%%%% TO DO %%%%%%%%%%%%%%%%%%
    
     disp('PCA : classification');
     
     % Centrer les données de test
     C = tes(:,tests) - Dc;
     
     % Projection de C sur la base PCA trouvée
     C_projected = Base_k' * C;  % Projection dans le sous-espace PCA
     
     % Reconstruction de C dans l'espace original
     C_reconstructed = Base_k * C_projected;
     
     % Calcul de la distance de reconstruction (erreur)
     taille = size(Base_k,1);
     di = norm((eye(taille)-Base_k*Base_k')*C)/norm(C);
     r(tests,k)= di;


     if(tests==k)

       figure(100+k)
       subplot(1,2,1); 
       imshow(reshape(tes(:,tests),[16,16]));
       title(['Chiffre original: ' num2str(k-1)]);
       subplot(1,2,2);

       C_rec = (Base_k*Base_k'*C)+Dc;
       imshow(reshape(C_rec,[16,16]));
       title('Reconstruction PCA');

     end
     
   % Classification depuis kernel ACP
     %%%%%%%%%%%%%%%%%%%%%%%%% TO DO %%%%%%%%%%%%%%%%%%
     disp('kernel PCA : classification');
     
     % Centrer le test point dans l'espace de features reproduisant kernel Hilbert
     test_centered = tes(:,tests) - Dc;
     
     % Calculer la projection dans l'espace kernel
     kernel_proj = zeros(length(alpha(:,1)),1);
     for idx = 1:size(alpha,2)
         kernel_val = exp_kernel(D(:,idx), test_centered, sigma);
         kernel_proj = kernel_proj + alpha(:,idx) * kernel_val;
     end
     
     % Sélectionner les composantes principales
     num_components = i;
     if num_components > length(kernel_proj)
         num_components = length(kernel_proj);
     end
     
     kernel_proj_trunc = kernel_proj(1:num_components);
     
     % Calcul de la distance pour la classification kernel PCA
     r2(tests,k) = norm(kernel_proj_trunc);
     
     %%%%%%%%%%%%%%%%%%%%%%%%% FIN TO DO %%%%%%%%%%%%%%%%%%    
 end
 
end


% Affichage du résultat de l'analyse par PCA
couleur = hsv(6);

figure(11)
for tests=1:6
     hold on
     plot(1:5, r(tests,:),  '+', 'Color', couleur(tests,:));
     hold off
 
     for i = 1:4
        hold on
         plot(i:0.1:(i+1),r(tests,i):(r(tests,i+1)-r(tests,i))/10:r(tests,i+1), 'Color', couleur(tests,:),'LineWidth',2)
         hold off
     end
     hold on
     if(tests==6)
       testa=9;
     else
       testa=tests;  
     end
     text(5,r(tests,5),num2str(testa));
     hold off
 end

% Affichage du résultat de l'analyse par kernel PCA
figure(12)
for tests=1:6
     hold on
     plot(1:5, r2(tests,:),  '+', 'Color', couleur(tests,:));
     hold off
 
     for i = 1:4
        hold on
         plot(i:0.1:(i+1),r2(tests,i):(r2(tests,i+1)-r2(tests,i))/10:r2(tests,i+1), 'Color', couleur(tests,:),'LineWidth',2)
         hold off
     end
     hold on
     if(tests==6)
       testa=9;
     else
       testa=tests;  
     end
     text(5,r2(tests,5),num2str(testa));
     hold off
 end