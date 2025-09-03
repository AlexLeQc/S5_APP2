%Alexis Guérard, Raphael Bouchard
%Bassin d'eau
clc
clear variables;
close all;

%Spécification
g = 9.81;               %gravité
m = 80;                 %Masse du participant référence
kf = 0.95;              %flottabilité
h1 = 10;                %hauteur de tombé
b = 47;                 %coefficient hydrodynamique
vf = 1;                 %Vitesse sécuritaire

%Calcul de la vitesse initial
vi = sqrt(2*g*h1);

%Vitesse à l'équilibre
vo = sqrt(m*g*(1-kf)/b);


%Verification de dv/dz = 0
dv_dz = g*(1-kf)/vo-b*vo/m; %Près de 0 apres vérification

%Constante
C = -g*(1-kf)/vo^2-b/m;

%Profondeur sécuritaire du bassin
z=(log(vf-vo)-log(vi-vo))/C;






