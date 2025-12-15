% Funciones de transferencia
Gs1 = tf([1], [2 1]);   %Estable
Gs2 = tf([1], [2 -1]);  %Inestable

% Respuestas
[y1, t1] = step(Gs1);
[y2, t2] = step(Gs2);

% Punto Estable
tau = 2;
t_est = 4*tau;        
y_est = 1 - exp(-t_est/tau);

% Graficas
subplot(1,2,1);

h1 = plot(t1, y1, 'Color', [0, 0.50, 0.55], 'LineWidth', 1.5);
hold on;
h2 = plot(t_est, y_est, '.r', 'MarkerSize', 20);

grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Respuesta Estable')
legend([h1 h2], {'Respuesta al escalón', 'Punto de estabilización'}, ...
       'Location', 'southeast')


subplot(1,2,2);
h3 = plot(t2, y2, 'Color', [1, 0.25, 0.8], 'LineWidth', 1.5);
grid on;
xlabel('Tiempo (segundos)')
ylabel('Amplitud')
title('Respuesta Inestable')
legend([h3], {'Respuesta al escalón'}, ...
       'Location', 'southeast')