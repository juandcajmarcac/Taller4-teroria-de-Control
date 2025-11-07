%Parametros del Circuito
Res = 100; % Resistencia (ohmios)
L = 0.1 ;% Inductancia (henrios)
Cap = 1e-6 ;% Capacitancia (faradios)

A = [-Res/L -1/L; 1/Cap 0]; % Matriz de Estado
B = [1/L; 0]; % Matriz de Entrada
C = [0 1]; % Matriz de Salida
D = 0; % Matriz de Transferencia directa


ts = 0.0001; % 1 ms
t = (0:ts:0.05)';

% Código para generar la señal arbitraria
tr1 = zeros(1, sum(t < 0.015)); % 0 V
tr2 = ones(1, sum(t >= 0.015 & t < 0.035)) * 5; % 5 V
tr3 = ones(1, sum(t >= 0.035)) * 10; % 10 V
arbsig = [tr1 tr2 tr3]';


% para caurdar los valores de la arbsig en un .csv
%data = [t arbsig];  % Columna 1: tiempo, Columna 2: señal
%writematrix(data, 'sig_arbitraria.csv');


% Aquí el código para definir el espacio de estados
function dx = modelRLC(t, x, A, B, u)
dx = A * x + B * u; % Ecuación de Estado
end


t = t(1:length(arbsig));
tspan = [0 ts];

x0 = [0; 0]; % Condición inicial
X = zeros(length(t), 2); % Almacén de estados
X(1,:) = x0.';
T = zeros(length(t), 1); % Vector de tiempo


for k = 2:length(t)
tspan = [t(k-1) t(k)];
u_k = arbsig(k); % Entrada correspondiente
[tk, xk] = ode45(@(t,x) modelRLC(t, x, A, B, u_k), tspan, X(k-1,:)');
X(k,:) = xk(end,:);
T(k) = tk(end);
end
...
    
% Continúa con el cálculo de la salida
SA = X * C.' + D * arbsig;   % Nx1

figure;
subplot(2,1,1);
plot(t, arbsig);
xlabel('Tiempo [s]');
ylabel('Entrada u(t)');
title('Señal arbitraria');

subplot(2,1,2);
plot(t, SA);
xlabel('Tiempo [s]');
ylabel('Salida Vc(t)');
title('Respuesta del sistema RLC');