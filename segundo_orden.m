% Parametros
Wn = 1;
Coef_amort1 = 0;
Coef_amort2 = 0.3;
Coef_amort3 = 1;
Coef_amort4 = 2;

% Funciones de Transferencia
num = [Wn^2];
den1 = [1 2*Wn*Coef_amort1 Wn^2];
den2 = [1 2*Wn*Coef_amort2 Wn^2];
den3 = [1 2*Wn*Coef_amort3 Wn^2];
den4 = [1 2*Wn*Coef_amort4 Wn^2];

Gs1 = tf(num,den1);
Gs2 = tf(num,den2);
Gs3 = tf(num,den3);
Gs4 = tf(num,den4);

% Tiempo
t = 0:0.01:20;

% Respuestas
y1 = step(Gs1, t);
y2 = step(Gs2, t);
y3 = step(Gs3, t);
y4 = step(Gs4, t);

% Graficas
figure

% Graficas Respuestas al escalon
subplot(2,4,1);
plot(t, y1, 'Color', [0, 0.50, 0.55], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Res. al escalón Sin amortiguamiento')

subplot(2,4,2);
plot(t, y2, 'Color', [1, 0.25, 0.8], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Res. al escalón Sub amortiguado')

subplot(2,4,3);
plot(t, y3, 'Color', [0.93, 0.69, 0.13], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Res. al escalón Críticamente amortiguado')

subplot(2,4,4);
plot(t, y4, 'Color', [0.49, 0.18, 0.56], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Res. al escalón Sobre amortiguado')



% Graficas diagramas de polos y ceros
subplot(2,4,5);
pzmap(Gs1);
title('D. Polos y ceros Sin amortiguamiento')

subplot(2,4,6);
pzmap(Gs2);
title('D. Polos y ceros Sub amortiguado')

subplot(2,4,7);
pzmap(Gs3);
title('D. Polos y ceros Críticamente amortiguado')

subplot(2,4,8);
pzmap(Gs4);
title('D. Polos y ceros Sobre amortiguado')