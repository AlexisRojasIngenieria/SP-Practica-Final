function Extent = funcion_calcula_extent_inv_rot( Matriz_Binaria )

    Matriz_Centrada = funcion_centra_objeto( Matriz_Binaria );
    Max = 0;

    for angulo = 0 : 5 : 355

        ImRotada = imrotate( Matriz_Centrada , angulo );
        [filas , columnas] = find( ImRotada );
        area_objeto = sum( ImRotada(:) );

        col_min = min( columnas );
        col_max = max( columnas );
        fila_min = min( filas );
        fila_max = max( filas );

        alto = fila_max - fila_min + 1;
        ancho = col_max - col_min + 1;

        area_bbox = alto * ancho;

        % Extensión para esa rotación

        Extension = area_objeto / area_bbox;

        if Max < Extension

            Max = Extension;

        end

    end

    Extent = Max;

end