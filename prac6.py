import control as ctrl
import matplotlib.pyplot as plt


# Parámetros del circuito
R = 5
L = 0.1
Cap = 220e-6


# Función de transferencia 
num = [1/(L*Cap)]
den = [1, R/L, 1/(L*Cap)]
Gs = ctrl.TransferFunction(num, den)


# Ganancias
Kp = 10
Ki = 1000
Kd = 0.01


# Implementación del Controlador PID
s = ctrl.TransferFunction.s
G_pid = Kp + Ki/s + Kd*s


# Lazo cerrado
G1 = ctrl.series(G_pid, Gs)
Trans_Fuc = ctrl.feedback(G1, 1)


# Gráficas
fig, axs = plt.subplots(1 , 2, figsize=(7, 8))

# Respuesta al escalón
t, y = ctrl.step_response(Trans_Fuc)
axs[0].plot(t, y)
axs[0].grid(True)
axs[0].set_title('Respuesta al escalón del sistema RLC con PID')
axs[0].set_xlabel('Tiempo (s)')
axs[0].set_ylabel('Amplitud')

# Diagramas de Polos y Ceros
ctrl.pzmap(Trans_Fuc, plot=True, ax=axs[1], grid=True)
axs[1].grid(True)
axs[1].set_title('Diagrama de Polos y Ceros')

plt.tight_layout()
plt.show()
