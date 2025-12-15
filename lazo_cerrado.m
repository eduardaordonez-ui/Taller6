% Funciones de Transferencia
G1 = tf([3],[1 0]);
G2 = tf([1], [1 0 1]);
H1 = tf([3], [1]);

G = series(G1,G2);
Trans_Fuc = feedback(G,H1);


% Tiempo
t = 0:0.01:10;

% Respuesta
y = step(Trans_Fuc, t);


% Polinomio del denominador
[num, den] = tfdata(Trans_Fuc, 'v');


% Grafica
figure
% Graficas Respuestas al escalon
subplot(1,2,1);
plot(t, y, 'Color', [0, 0.50, 0.55], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Respuesta al escalón')

% Graficas diagramas de polos y ceros
subplot(1,2,2);
pzmap(Trans_Fuc);
title('Diagrama de Polos y ceros')