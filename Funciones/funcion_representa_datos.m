function funcion_representa_datos( X , Y , espacioCcas , nombresProblema )

    dim = length(espacioCcas);

    nombreDescriptores = nombresProblema.descriptores;
    nombreClases = nombresProblema.clases;
    simbolosClases = nombresProblema.simbolos;

    numClases = length(nombreClases);

    figure;
    hold on;

    if dim == 2

        c1 = espacioCcas(1);
        c2 = espacioCcas(2);

        for i = 1 : numClases

            Xi = X( Y == i , : );
            plot( Xi(:, c1) , Xi(:, c2) , simbolosClases{i} , 'LineStyle' , 'none' , 'MarkerSize', 8 );

        end

        xlabel( nombreDescriptores{ c1 } );
        ylabel( nombreDescriptores{ c2 } );

        title( "Representación de datos en 2D" );
        legend( nombreClases , 'Location' , 'best' );
        grid on;

    elseif dim == 3

        c1 = espacioCcas( 1 );
        c2 = espacioCcas( 2 );
        c3 = espacioCcas( 3 );

        for i = 1 : numClases

            Xi = X( Y == i , : );
            plot3( Xi( : , c1 ) , Xi( : , c2 ) , Xi( : , c3 ) , simbolosClases{i} , 'LineStyle' , 'none' , 'MarkerSize' , 8 );

        end

        xlabel( nombreDescriptores{ c1 } );
        ylabel( nombreDescriptores{ c2 } );
        zlabel( nombreDescriptores{ c3 } );

        title( "Representación de datos en 3D" );

        legend( nombreClases , 'Location' , 'best' );

        grid on;
        rotate3d on;

    end

    hold off;

end