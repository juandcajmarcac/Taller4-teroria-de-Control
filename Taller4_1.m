%Parametros del Circuito
Res = 100; % Resistencia 
L = 0.1 ;% Inductancia 
Cap = 1e-6 ;% Capacitancia 

A = [-Res/L -1/L; 1/Cap 0]; % Matriz de Estado
B = [1/L; 0]; % Matriz de Entrada
C = [0 1]; % Matriz de Salida
D = 0; % Matriz de Transferencia directa

%sys = ss(A,B,C,D);
%%subplot(2,1,1);
%step(sys);
%xlabel('Time [s]'); ylabel('Vc [V]');
%subplot(2,1,2);
%impulse(sys);
%xlabel('Time [s]'); ylabel('Vc [V]');

function dx = modelRLC(t, x, A, B, u)
 dx = A * x + B * u;
 % Ecuación de Estado
 end

[num, den] = ss2tf(A,B,C,D);
[Ap, Bp, Cp, Dp] = tf2ss(num,den);

ts = 0.015;
 % Tiempo de simulación
 tspan = [0 ts];
 u = 1;
 x0 = [0; 0];
 % Voltaje de entrada
 % Condiciones iniciales
 [t, X] = ode45(@(t,x) modelRLC(t, x, A, B, u), tspan, x0);
 y = C * X.' + D * u;

plot(t,y, 'LineWidth', 2);
xlabel('Time [s]'); ylabel('Vc [V]');
grid on
