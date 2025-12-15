% Parametros del circuito
R = 5;           % Ohmios
L = 0.1;         % Henrios
Cap = 220e-6;    % Faradios


% Función de Transferencia
num = [1/(L*Cap)];
den = [1 R/L 1/(L*Cap)];
Gs = tf(num, den);


% Ganancias
Kp = 10;
Ki = 1000;
Kd = 0.01;


% Implementación del Controlador PID
s = tf('s');

Gp = Kp;
Gi = Ki/s;
Gd = Kd*s;

G_pid = parallel(Gp, parallel(Gi, Gd));


% Lazo Cerrado
G1 = series(G_pid, Gs);
Trans_Fuc = feedback(G1, 1);


% Polinomio del denominador
[num, den] = tfdata(Trans_Fuc, 'v');


% Gráfica
figure

subplot(2,1,1)
step(Trans_Fuc)
grid on
title('Respuesta al escalón del sistema RLC con PID')
xlabel('Tiempo (s)')
ylabel('Amplitud')


subplot(2,1,2)
pzmap(Trans_Fuc)     % Polos y ceros
title('Diagrama de Polos y Cerros')



