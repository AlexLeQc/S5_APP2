%Alexis Guérard
%Formatif raesangur
clc
clear variables;
close all;

%Exercie numero 3
X = [0.0; 0.1; 0.2; 0.3; 0.4; 0.5];
Y = [12500; 170000; 207500; 185000; 162500; 200000];

%On essaie le nombre de coefficient, on commence à N-3 = 3 jusqu'a 6
phi_1 = X.^0;
phi_2 = X;
phi_3 = X.^2;
phi_4 = X.^3;
phi_5 = X.^4;
phi_6 = X.^5;

%On creer nos différentes matrices P
P_3 = [phi_1, phi_2, phi_3];
P_4 = [phi_1, phi_2, phi_3, phi_4];
P_5 = [phi_1, phi_2, phi_3, phi_4, phi_5];
P_6 = [phi_1, phi_2, phi_3, phi_4, phi_5, phi_6];

%On trouve nos différente matrices A avec A= P^-1*Y
A_3 = pinv(P_3)*Y;
A_4 = pinv(P_4)*Y;
A_5 = pinv(P_5)*Y;
A_6 = pinv(P_6)*Y;

%On creer nos fonction
F_3 = A_3(1)+ A_3(2).*X+ A_3(3).*X.^2;
F_4 = A_4(1)+ A_4(2).*X+ A_4(3).*X.^2+ A_4(4).*X.^3;
F_5 = A_5(1)+ A_5(2).*X+ A_5(3).*X.^2+ A_5(4).*X.^3+ A_5(5).*X.^4;
F_6 = A_6(1)+ A_6(2).*X+ A_6(3).*X.^2+ A_6(4).*X.^3+ A_6(5).*X.^4+ A_6(6).*X.^5;

%On trouve nos Erreur RMSE
RMS_3 = rmse(F_3, Y);
RMS_4 = rmse(F_4, Y);
RMS_5 = rmse(F_5, Y);
RMS_6 = rmse(F_6, Y);
