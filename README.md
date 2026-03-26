# Hilbert Analysis - Collection de Projets MATLAB en Traitement de Signaux et Images

## 📋 Description Générale

Ce repository contient une collection de projets MATLAB/Octave pour l'analyse de signaux et d'images en utilisant différentes techniques mathématiques :

1. **Reconnaissance de Chiffres par Kernel PCA** - Classification de chiffres manuscrits
2. **Traitement d'Images par Ondelettes Haar** - Décomposition multi-résolution

Les deux projets illustrent des concepts fondamentaux :
- **Machine Learning** : Réduction de dimensionalité (PCA, Kernel PCA)
- **Traitement du Signal** : Analyse temps-fréquence (Ondelettes)
- **Vision par Ordinateur** : Reconnaissance et classification

## 🗂️ Structure

```
Hilbert-Analysis/
├── digit-recognition-denoising-kernel-pca/
│   ├── README.md                    # Documentation détaillée
│   ├── Reconnaissance_chiffre.m     # Script principal
│   ├── Data/                        # Données d'entraînement
│   └── Utils/                       # Fonctions utilitaires
│
├── wavelets-image-processing/
│   ├── README.md                    # Documentation détaillée
│   ├── demo_haar.m                  # Script de démonstration
│   ├── decomp_haar.m                # Décomposition Haar
│   ├── reconstruction_haar.m        # Reconstruction Haar
│   ├── read_image.m                 # Chargement d'images
│   └── cameraman.png                # Image d'exemple
│
├── README.md                        # Ce fichier
└── .gitignore
```

## 🎯 Projets

### 1. Reconnaissance de Chiffres avec Kernel PCA

**Objectif** : Reconnaître et classifier des chiffres manuscrits en utilisant deux approches complémentaires.

**Techniques :**
- Principal Component Analysis (PCA)
- Kernel PCA avec kernels RBF et polynomiaux
- Débruitage gaussien
- Projection dans espaces kernel

**Résultats** :
- Classification par distance de reconstruction
- Comparaison visuelle PCA vs Kernel PCA
- Robustesse au bruit

### 2. Traitement d'Images par Ondelettes Haar

**Objectif** : Implémenter la décomposition et reconstruction d'images par ondelettes.

**Techniques :**
- Ondelettes de Haar
- Analyse multi-résolution
- Décomposition hiérarchique
- Compression et débruitage

**Fonctionnalités** :
- Décomposition multi-échelle
- Reconstruction parfaite
- Détection d'arêtes via coefficients de détails
- Visualisation des approximations

### Exécution Rapide

#### Reconnaissance de Chiffres
```matlab
cd digit-recognition-denoising-kernel-pca
Reconnaissance_chiffre
```

#### Ondelettes Haar
```matlab
cd wavelets-image-processing
demo_haar
```

### Utilisation Personnalisée

Voir les READMEs spécifiques de chaque projet pour :
- Paramètres ajustables
- Exemples d'utilisation
- API des fonctions

## 📚 Concepts Mathématiques

### PCA (Principal Component Analysis)
Réduction de dimensionalité par diagonalisation de la matrice de covariance :
$$\Sigma = \frac{1}{n} \sum_{i=1}^{n} (x_i - \bar{x})(x_i - \bar{x})^T$$

### Kernel PCA
Extension non-linéaire via kernels :
$$\phi : X \rightarrow \mathcal{H}, \quad K(x,y) = \langle \phi(x), \phi(y) \rangle$$

### Ondelettes de Haar
Base orthonormée pour décomposition multi-résolution :
$$f(t) = \sum_k c_J(k)\phi_{J,k}(t) + \sum_{j=1}^{J}\sum_k d_j(k)\psi_{j,k}(t)$$

## 📊 Résultats Attendus

### Reconnaissance de Chiffres
- 6 figures de reconstruction (1-5, 9)
- 1 courbe de classification PCA
- 1 courbe de classification Kernel PCA
- Taux de reconnaissance > 85% avec bruit minimal

### Ondelettes
- Décomposition multi-résolution complète
- Reconstruction exacte (erreur < 1e-10)
- Mise en évidence des arêtes via détails

## 🔧 Modification et Extension

Les projets sont conçus pour être facilement modificables :

### Pour l'ajout de features
1. Ajouter les fonctions dans `Utils/` ou créer une section

### Pour l'adaptation de paramètres
1. Modifier les vitres Hyperparamètres au début des scripts
2. Relancer la simulation

### Pour de nouvelles données
1. **Chiffres** : Placer des images JPG dans le répertoire racine
2. **Images** : Placer des PNG et adapter `read_image.m`

## ⚙️ Configuration Détaillée

### digit-recognition-denoising-kernel-pca

**Hyperparamètres principaux :**
```matlab
sig0 = 0.2;           % Niveau de bruit
sigma = 1;            % Largeur kernel RBF
e = 0.01;             % Seuil d'énergie PCA
epsilon = 0.1;        % Seuil Kernel PCA
```

### wavelets-image-processing

**Paramètres :**
```matlab
J = log2(n);          % Profondeur de décomposition
```

