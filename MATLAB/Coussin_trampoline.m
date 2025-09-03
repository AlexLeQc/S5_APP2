%Alexis Guérard, Raphael Bouchard
%Coussin-trampoline
clc
clear variables;
close all;

%Spécification
g = 9.81;   %gravité
mp = 80;    %Masse du participant référence
mb = 8;     %Masse du ballon
k = 6000;   %Rigidité du coussin
h0 = 5;     %hauteur de tombé
m = mp + mb;

%Calcul du delta H
delta_h = roots([-1/2*k, -m*g, m*g*h0]);


