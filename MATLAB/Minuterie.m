%Alexis Guérard, Raphael Bouchard
%Minuterie
clc
close all;
clear variables;

%Spécification
mb = 8;         %Masse ballon
mp = 80;        %Masse personne
e = 0.8;        %Coefficient de restitution
Lt = 3;         %Longueur de la trappe
marge = 0.02;   %Marge de sécurité
km = 1000/3600;
vp = 6.11;      %Vitesse de la personne (m/s)
vb = -1;

%Cas ou le ballon est attrapé
V_pf1 = (mp*vp + mb * vb)/(mp+mb);

%Cas ou le ballon rebondit
V_pf2 = (mp*vp/mb + vb - e*(vp-vb))/(1 + mp/mb);

%Calcul des temps

t_g1 = Lt/V_pf1;
t_g2 = Lt/V_pf2;

delta_t = (t_g1 + t_g2)/2;

verif_G1 = delta_t - 0.02;      %Plus haut que t_g1
verif_G2 = delta_t + 0.02;      %Plus bas que t_g2

marge_reelle = t_g2-delta_t;