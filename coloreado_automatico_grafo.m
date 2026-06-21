function coloreado_automatico_grafo()
    clc;
    disp('--- Coloreado Automático de Grafos ---');

    num_nodos = input('¿Cuántos nodos tiene el grafo?: ');
    if isempty(num_nodos) || num_nodos <= 0
        disp('Número de nodos inválido.');
        return;
    end

    matriz_ady = zeros(num_nodos, num_nodos);
    disp('\n--- Configuración de Aristas (Conexiones) ---');
    disp('Introduce las conexiones. Para terminar, presiona Enter vacío.');

    while true
        origen = input('Nodo origen: ');
        if isempty(origen), break; end

        destino = input('Nodo destino: ');
        if isempty(destino), break; end

        if origen > 0 && origen <= num_nodos && destino > 0 && destino <= num_nodos
            matriz_ady(origen, destino) = 1;
            matriz_ady(destino, origen) = 1;
        else
            disp('¡Error! Los nodos deben estar dentro del rango.');
        end
    end

    asignacion_colores = zeros(1, num_nodos);
    asignacion_colores(1) = 1;
    colores_disponibles = false(1, num_nodos);

    for u = 2:num_nodos
        for v = 1:num_nodos
            if matriz_ady(u, v) == 1 && asignacion_colores(v) != 0
                colores_disponibles(asignacion_colores(v)) = true;
            end
        end

        primer_color_libre = 1;
        while primer_color_libre <= num_nodos
            if colores_disponibles(primer_color_libre) == false
                break;
            end
            primer_color_libre = primer_color_libre + 1;
        end

        asignacion_colores(u) = primer_color_libre;
        colores_disponibles(:) = false;
    end

    paleta_rgb = [
        0.9, 0.3, 0.3;
        0.3, 0.8, 0.3;
        0.3, 0.5, 0.9;
        0.9, 0.9, 0.2;
        0.8, 0.4, 0.9;
        0.3, 0.9, 0.9;
        0.9, 0.6, 0.2
    ];

    num_colores_usados = max(asignacion_colores);
    if num_colores_usados > size(paleta_rgb, 1)
        paleta_rgb = [paleta_rgb; rand(num_colores_usados - size(paleta_rgb, 1), 3)];
    end

    angulos = linspace(0, 2*pi, num_nodos + 1)(1:end-1);
    x = cos(angulos);
    y = sin(angulos);

    figure;
    hold on;
    axis equal;
    title(sprintf('Grafo Coloreado Automáticamente (%d Colores Usados)', num_colores_usados));

    for i = 1:num_nodos
        for j = i+1:num_nodos
            if matriz_ady(i, j) == 1
                plot([x(i), x(j)], [y(i), y(j)], 'k-', 'LineWidth', 1.5);
            end
        end
    end

    for i = 1:num_nodos
        color_idx = asignacion_colores(i);
        color_rgb = paleta_rgb(color_idx, :);

        plot(x(i), y(i), 'o', 'MarkerSize', 26, ...
             'MarkerFaceColor', color_rgb, 'MarkerEdgeColor', [0.2 0.2 0.2], 'LineWidth', 1.5);

        text(x(i), y(i), num2str(i), 'HorizontalAlignment', 'center', ...
             'FontWeight', 'bold', 'FontSize', 11, 'Color', 'black');
    end

    xlim([-1.3, 1.3]);
    ylim([-1.3, 1.3]);
    set(gca, 'visible', 'off');
    hold off;

    fprintf('\n¡Completado! El número cromático estimado obtenido es: %d\n', num_colores_usados);
end
