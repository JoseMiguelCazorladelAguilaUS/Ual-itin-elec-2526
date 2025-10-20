
close all
clear all

%%

%Problemas TeóriCos

%%

%Ejercicio 1

R=180;

L=90e-3;

V=18;

tau=L/R; %sol= 5e-4 

s=tf('s');

I = ((1/R)/(tau*s + 1))*V;

[y,t_out]=step(I);

plot(t_out,y);
xlabel('Tiempo (s)');
ylabel('Respuesta de corriente (A)');
title('Respuesta');
grid on;

% Tiempo para la corriente alcanzar el 75%
t_75 = -tau * log(1 - 0.75);

%%

%EjerCicio 2

R=820;

C=10e-6;

Vinit=30;

Vfinal=10;

Iinit=Vinit/R; %Iinit=0.0366 A

tau=R*C;

treduC=-tau*log(Vfinal/Vinit); %treduC=9 ms

%%

%Ejercicio 3

% Los condensadores y las bobinas no pueden cambiar de forma instantanea
% porque para ello requiere una energía infinita dentro de ellos según su
% formula de energías almacenadas.
%%
%Problemas PráctiCos
%%

R=250;

L=100e-3;

C=10e-6;

Vin=12;

s=tf('s');

% Función de transferencia de Vc(s)/Vin(s)
H_VC = (1/(s*C)) / (R + L*s + 1/(s*C));

% Función de transferencia de I(s)/Vin(s)
H_I = 1 / (R + L*s + 1/(s*C));

% Multiplicamos por Vin (escalón de 12 V)
VC = Vin * H_VC;
IL = Vin * H_I;

% Respuesta escalón
[y_VC, t_VC] = step(VC);
[y_IL, t_IL] = step(IL);

% Gráficas
figure;
plot(t_VC, y_VC, 'b', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Voltaje en el condensador (V)');
title('Respuesta escalón - Voltaje en el condensador');
grid on;

figure;
plot(t_IL, y_IL, 'r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Corriente en la bobina (A)');
title('Respuesta escalón - Corriente en la bobina');
grid on;

%%
%Problemas Avanzado

%%

R = 200;
L = 50e-3;
C = 50e-6;  
Vinit = 25;
s = tf('s');

% Función de transferencia de Vc(s)/Vin(s)
H_VC = 1/(s*C) / (R + L*s + 1/(s*C));
H_VC = minreal(H_VC);

% Obtener polos
poles = pole(H_VC)

% Cálculo de alpha y beta
alpha = R/(2*L)
omega_0 = 1/sqrt(L*C)
beta = sqrt(alpha^2 - omega_0^2)

% Verificación: los polos deberían ser -alpha ± beta
polo1 = -alpha + beta
polo2 = -alpha - beta

%Polos distintos y reales. Sistema sobreamortiguado

%Sacamos curva de intensidad

H_I = 1 / (R + L*s + 1/(s*C));
H_I = minreal(H_I);

[y_i,x_i] = step(Vinit * H_I);

figure;
plot(x_i,y_i);
xlabel('Tiempo (s)');
ylabel('Corriente i(t) (A)');
title('Corriente i(t) en el circuito RLC serie');
grid on;