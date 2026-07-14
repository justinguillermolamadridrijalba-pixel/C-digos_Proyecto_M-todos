
% Diferencias Finitas Centradas para Tasa de Cambio (dV/dt) y Umbral
clear; clc; close all;

%Definimos los vectores de datos de la Tabla
t = [1.120, 1.124, 1.128, 1.132, 1.136];
V = [1.45,  2.10,  3.20,  1.80,  1.48];
h = 0.004;                             
% Aplicamos diferencias finitas centradas directamente por índices
derivada = zeros(1, length(t)); % Inicializamos el vector de derivadas con ceros

% Punto 2 (t = 1.124 s)
derivada(2) = (V(3) - V(1)) / (2 * h);

% Punto 3 (t = 1.128 s)
derivada(3) = (V(4) - V(2)) / (2 * h);

% Punto 4 (t = 1.132 s)
derivada(4) = (V(5) - V(3)) / (2 * h);

% 3. Mostrar los resultados en pantalla
fprintf('--- RESULTADOS DE LA DERIVACIÓN NUMÉRICA (dV/dt) ---\n');
for i = 2:4
    fprintf('En t = %.3f s -> Tasa de cambio (dV/dt) = %8.2f V/s\n', t(i), derivada(i));
end

% GRAFICACIÓN: Señal Original vs. Derivada y Umbral de Detección

figure('Color', 'w', 'Position', [100, 100, 800, 600]);

% --- Gráfica Superior: La señal de ECG (Voltaje vs Tiempo) ---
subplot(2,1,1);
plot(t, V, '-o', 'Color', [0, 0.4470, 0.7410], 'LineWidth', 2, 'MarkerFaceColor', 'b');
grid on;
title('Señal Cruda de ECG (Tabla 1) - Complejo QRS', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Voltaje (V)', 'FontWeight', 'bold');
xlim([1.118, 1.138]);

% --- Gráfica Inferior: La Derivada (Tasa de Cambio) vs Umbral ---
subplot(2,1,2);
umbral = 50; % Umbral de detección establecido en el informe

% Trazamos la derivada (solo los puntos válidos calculados)
plot(t(2:4), derivada(2:4), '-s', 'Color', [0.8500, 0.3250, 0.0980], 'LineWidth', 2, 'MarkerFaceColor', 'r');
hold on;

% Trazamos la línea del Umbral
yline(umbral, '--k', 'Umbral de Detección (50 V/s)', 'LineWidth', 1.5, 'LabelHorizontalAlignment', 'left');

grid on;
title('Tasa de Cambio (dV/dt) mediante Diferencias Finitas Centradas', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Tiempo (s)', 'FontWeight', 'bold');
ylabel('Tasa de Cambio (V/s)', 'FontWeight', 'bold');
xlim([1.118, 1.138]);

% Añadir leyenda para máxima claridad
legend('Derivada Calculada (O(h^2))', 'Umbral Fijo', 'Location', 'northeast');