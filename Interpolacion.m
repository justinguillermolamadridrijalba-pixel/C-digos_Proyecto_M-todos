% =========================================================================
% Interpolación de Lagrange
% Ideal para Métodos Numéricos
% =========================================================================

clear; clc; close all;

% 1. Ingresar los datos de la tabla
x = [1.100, 1.120, 1.124, 1.128, 1.132, 1.136]; % Tiempo (seg)
y = [1.50, 1.45, 2.10, 3.20, 1.80, 1.48];       % Voltaje (V)

% Obtener la cantidad de puntos
n = length(x);

% 2. Crear una variable simbólica 'X' para construir la ecuación
syms X;
polinomio = 0; % Inicializamos el polinomio en cero

% 3. Bucle principal para calcular el Polinomio de Lagrange
for i = 1:n
    % Inicializamos el término base L_i(x) en 1
    L = 1; 

    % Bucle secundario para las multiplicaciones de L_i(x)
    for j = 1:n
        if i ~= j
            % Construimos: (X - x_j) / (x_i - x_j)
            L = L * (X - x(j)) / (x(i) - x(j));
        end
    end

    % Sumamos al polinomio final: y_i * L_i(x)
    polinomio = polinomio + y(i) * L;
end

% 4. Simplificar y mostrar el resultado
polinomio_final = expand(polinomio); % 'expand' desarrolla los paréntesis
polinomio_final = vpa(polinomio_final, 5); % Redondea a 5 cifras significativas para no saturar la pantalla

disp('El Polinomio Interpolador de Lagrange es:');
disp(polinomio_final);

% 5. Gráfica de los puntos y la curva interpoladora
figure;
fplot(polinomio_final, [1.09, 1.15], 'b-', 'LineWidth', 1.5); % Grafica la curva
hold on;
plot(x, y, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');    % Grafica los puntos originales
title('Interpolación de Lagrange: Voltaje vs Tiempo');
xlabel('Tiempo (seg)');
ylabel('Voltaje (V)');
legend('Polinomio de Lagrange', 'Datos Originales');
grid on;
hold off;