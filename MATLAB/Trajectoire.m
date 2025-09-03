%Alexis Guérard, Raphael Bouchard
%Glissade
clc
clear variables;
close all;

%Spécification
yf = 12.5;       %Coordonnées de contrôle
P = [1 0 0 0 0; 1 8 64 512 4096; 1 15 225 3375 50625; 1 20 400 8000 160000; 1 25 625 15625 390625];
Y = [30; 19; 20; 16; yf];

%Interpolation
A = pinv(P)* Y;

f_x = @(x) (A(1) + A(2).*x + A(3).*x.^2 + A(4).*x.^3 + A(5).*x.^4);

%Vérification
p_A = f_x(0);
p_B = f_x(8);
p_C = f_x(15);
p_D = f_x(20);
p_E = f_x(25);

%Graphique
figure(1);
fplot(f_x, [0,25], LineWidth=2);
hold on;
title('Courbe de la trajectoire de la glissade');
ylabel('Coordonnée verticale (m)');
xlabel('Coordonnée horizontale (m)');
plot([0, 8, 15, 20, 25], [30, 19, 20, 16, yf], 'bo', 'MarkerSize', 5, 'MarkerFaceColor', 'b');

%Courbe de la vitesse
uf = 0.624;         %Coefficient de friction
RMS = 0.018041415940249; %RMS calculer dans Approximation.m
ufmin = uf - RMS;
ufmax = uf + RMS;
g = 9.81;

v =@(x) 3.6*sqrt(2*g*(Y(1)-uf*x -(A(1) + A(2).*x + A(3).*x.^2 + A(4).*x.^3 + A(5).*x.^4)));
vmax = @(x) 3.6*sqrt(2*g*(Y(1)-ufmin*x -(A(1) + A(2).*x + A(3).*x.^2 + A(4).*x.^3 + A(5).*x.^4)));
vmin = @(x) 3.6*sqrt(2*g*(Y(1)-ufmax*x -(A(1) + A(2).*x + A(3).*x.^2 + A(4).*x.^3 + A(5).*x.^4)));

%Courbe
figure;
fplot(v, [0,25], LineWidth=1);
hold on;
title('Vitesse du participant le long de la trajectoire');
xlabel('Coordonnée horizontale (m)');
ylabel('Vitesse (km/h)');
fplot(vmax, [0,25], LineWidth=1);
fplot(vmin, [0,25], LineWidth=1);
hold off;

%Vitesse avec erreur au point E
vf= v(25);
vfmax = vmax(25);
vfmin = vmin(25);
dif_vitesse = vfmax - vfmin;



