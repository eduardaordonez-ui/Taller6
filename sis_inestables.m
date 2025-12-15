% Funciones de Transferencia
num = [1];
den1 = [1 -0.5 4];
den2 = [25 -12.5 1];

Gs1 = tf(num,den1);
Gs2 = tf(num,den2);

% Tiempo
t = 0:0.01:30;

% Respuestas
y1 = step(Gs1, t);
y2 = step(Gs2, t);

% Graficas
figure

% Graficas Respuestas al escalon
subplot(2,2,1);
plot(t, y1, 'Color', [0, 0.50, 0.55], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Sistema Inestable Oscilante')

subplot(2,2,2);
plot(t, y2, 'Color', [1, 0.25, 0.8], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Sistema Inestable No Oscilante')

% Graficas diagramas de polos y ceros
subplot(2,2,3);
pzmap(Gs1);
title('Diagrama de Polos y ceros')

subplot(2,2,4);
pzmap(Gs2);
title('Diagrama de Polos y ceros')
