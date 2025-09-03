%Alexis Guérard, Raphael Bouchard
%Approximation de la courbe du coefficient de friction

clc
clear variables;
close all;

O = [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100];
C = [0.87, 0.78, 0.71, 0.61, 0.62, 0.51, 0.51, 0.49, 0.46, 0.48, 0.46];

phi1 = (O.^0).';
phi2 = (O.^1).';
phi3 = (O.^2).';

%Coefficient
P = [phi1, phi2, phi3];
Y = C';
A = (pinv(P.'*P)*P.'*Y)';

%Fonction qui approxime la courbe
f = A(1) + A(2).*O + A(3).*O.^2;
f_x = @(x) (A(1) + A(2).*x + A(3).*x.^2);
pourcentage = f_x(32.5);

%Graphique
figure
plot(O,C, 'go', 'MarkerSize', 5, 'MarkerFaceColor', 'g');
hold on;
fplot(f_x, [0,100], 'b', LineWidth=2);
title('Courbe approximant le coefficient de friction');
xlabel('Ouverture de la valve (%)');
ylabel('Coefficient de friction')

%Calcul des erreurs
E= sum((f-C).^2);
RMS=sqrt(1/11.*E);






