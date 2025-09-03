%Alexis Guérard
%Formatif

%Exercie #3
clc
clear variables;
close all;

X = [0; 1; 2; 3; 4; 5; 6; 7];
Y = [0; 37.91; 58.51; 82.37; 128.2; 154.3; 144.5; 17.78];

phi_1 = X.^0;
phi_2 = X;
phi_3 = X.^2;
phi_4 = X.^3;
phi_5 = X.^4;

P = [phi_1, phi_2, phi_3, phi_4, phi_5];

A = (pinv(P)*Y);

A_1=(pinv(P)*Y);

g_x = A(1) + A(2).*X + A(3).*X.^2 + A(4).*X.^3 + A(5).*X.^4;

Erreur = sum((g_x - Y).^2, 'all');

RMS = sqrt(1/length(Y)*Erreur);

RMSE = rmse(g_x, Y);

y_barre = 1/length(Y)*sum(Y, 'all');

R_carre = sum((g_x-y_barre).^2, 'all')/(sum((Y-y_barre).^2, 'all'));

R_carre_x = sum((g_x-y_barre).^2)/(sum((Y-y_barre).^2));