% =========================================================================
% Gráfica y Cálculo de Área Bajo la Curva (Complejo QRS) 
% Método: Regla de Simpson 1/3
% =========================================================================

% 1. Ingresar los datos de la tabla (Onda Q a Onda S)
t = [1.120, 1.124, 1.128, 1.132, 1.136]; % Tiempo (seg)
V = [1.45, 2.10, 3.20, 1.80, 1.48];      % Voltaje (V)

% 2. Identificar el paso (h) y aplicar Regla de Simpson 1/3
h = t(2) - t(1); 
n = length(t);
suma_impares = sum(V(2:2:n-1)); 
suma_pares = sum(V(3:2:n-2));   
Area = (h/3) * (V(1) + 4*suma_impares + 2*suma_pares + V(n));

% 3. Interpolar para suavizar la curva visualmente (solo para el gráfico)
t_interp = linspace(min(t), max(t), 100);
V_interp = spline(t, V, t_interp);

% 4. Configurar y generar la figura
figure('Name', 'Integración Numérica QRS', 'Color', 'w');
hold on;
grid on;

% 5. Sombrear el área bajo la curva (desde y=0 hasta la curva interpolada)
fill([t_interp, fliplr(t_interp)], [V_interp, zeros(size(V_interp))], ...
    [0.2 0.6 0.8], 'FaceAlpha', 0.3, 'EdgeColor', 'none');

% 6. Graficar la curva suavizada y los puntos discretos experimentales
plot(t_interp, V_interp, 'b-', 'LineWidth', 1.5);
plot(t, V, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

% 7. Etiquetas y diseño del gráfico
title('Evaluación Energética: Área bajo la curva del Complejo QRS');
xlabel('Tiempo (seg)');
ylabel('Voltaje (V)');
legend(sprintf('Área calculada (Simpson 1/3) = %.4f V*s', Area), ...
    'Curva QRS Interpolada', ...
    'Datos discretos ADC (250 Hz)', ...
    'Location', 'NorthWest');
hold off;

% Imprimir resultado en consola
fprintf('El área calculada del complejo QRS es: %.4f V*s\n', Area);