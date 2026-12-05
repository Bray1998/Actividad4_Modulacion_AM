%% ACTIVIDAD FORMATIVA 4
% Implementacion y analisis de un sistema de modulacion AM

clc;
clear;
close all;

%% Señal de información

% Frecuencia de muestreo
Fs = 20000;

% Vector de tiempo
t = 0:1/Fs:0.05;

% Frecuencia del mensaje
Fm = 100;

% Crear señal de baja frecuencia
mensaje = sin(2*pi*Fm*t);

%% Graficar la señal de entrada

figure;
plot(t,mensaje,'b','LineWidth',1.5);
grid on;

title('Senal de Informacion');
xlabel('Tiempo (s)');
ylabel('Amplitud');
%% Señal portadora

% Frecuencia de la portadora
Fc = 2000;

% Crear portadora
portadora = cos(2*pi*Fc*t);

%% Graficar portadora

figure;
plot(t,portadora,'r','LineWidth',1.2);
grid on;

title('Senal Portadora');
xlabel('Tiempo (s)');
ylabel('Amplitud');
%% Modulación AM

% Indice de modulacion
mu = 0.8;

% Señal modulada AM
senalAM = (1 + mu*mensaje).*portadora;

%% Graficar señal modulada

figure;
plot(t,senalAM,'k','LineWidth',1.2);
grid on;

title('Senal Modulada AM');
xlabel('Tiempo (s)');
ylabel('Amplitud');
%% Analisis en Frecuencia

N = length(senalAM);

Y = fft(senalAM);

f = (0:N-1)*(Fs/N);

figure;
plot(f,abs(Y),'LineWidth',1.2);

title('Espectro de Frecuencia de la Senal AM');
xlabel('Frecuencia (Hz)');
ylabel('Magnitud');
xlim([0 4000]);
grid on;
%% Analisis de Ruido

% Generar ruido gaussiano
ruido = 0.2 * randn(size(senalAM));

% Señal AM con ruido
senalRuidosa = senalAM + ruido;

% Graficar señal con ruido
figure;
plot(t,senalRuidosa,'m');

title('Senal AM con Ruido');
xlabel('Tiempo (s)');
ylabel('Amplitud');
grid on;
%% Analisis de Atenuacion

% Reducir amplitud de la señal
senalAtenuada = 0.5 * senalAM;

% Graficar señal atenuada
figure;
plot(t,senalAtenuada,'g');

title('Senal AM Atenuada');
xlabel('Tiempo (s)');
ylabel('Amplitud');
grid on;
%% Analisis de Distorsion

% Aplicar distorsion no lineal
senalDist = tanh(1.5 * senalAM);

% Graficar señal distorsionada
figure;
plot(t,senalDist,'c');

title('Senal AM Distorsionada');
xlabel('Tiempo (s)');
ylabel('Amplitud');
grid on;
%% Comparacion Final

figure;

subplot(4,1,1)
plot(t,senalAM,'k')
title('AM Original')
grid on;

subplot(4,1,2)
plot(t,senalRuidosa,'m')
title('AM con Ruido')
grid on;

subplot(4,1,3)
plot(t,senalAtenuada,'g')
title('AM Atenuada')
grid on;

subplot(4,1,4)
plot(t,senalDist,'c')
title('AM Distorsionada')
grid on;