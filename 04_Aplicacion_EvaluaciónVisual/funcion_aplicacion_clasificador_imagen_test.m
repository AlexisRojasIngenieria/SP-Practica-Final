function funcion_aplicacion_clasificador_imagen_test( numeroImagenTest , clasificador )

    load( "./01_GeneracionDatos/DatosGenerados/datos_estandarizacion.mat" , "M" , "D" );
    load( "./ImagenesPractica/Test/YTest0" + numeroImagenTest + ".mat" , "YTest" );

    Imagen = imread( "./ImagenesPractica/Test/Test0" + numeroImagenTest + ".bmp" );

    if size( Imagen , 3 ) == 3

        Imagen = rgb2gray( Imagen );

    end

    [ Ietiq , N ] = funcion_segmenta_imagen( Imagen );

    XImagen = funcion_calcula_descriptores_imagen( Ietiq , N );
    XImagenEst = XImagen;

    for i = 1 : size( XImagen , 2 )
        
        if i ~= 23 && D( i ) ~= 0
        
            XImagenEst( : , i ) = ( XImagen( : , i ) - M( i ) ) / D( i );
        
        end

    end

    if strcmpi( clasificador , 'KNN' )

        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_KNN.mat" , "espacioCcas" , "K" , "nombresProblema" , "XTrain" , "YTrain" );

        XImagenKNN = XImagenEst( : , espacioCcas );

        Y = funcion_knn ( XImagenKNN , XTrain , YTrain , K );

    elseif strcmpi( clasificador , 'NBG' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_NBG.mat" , "desviaciones" , "espacioCcas" , "medias" , "nombresProblema" , "probabilidadPriori" );

        XImagenNBG = XImagenEst( : , espacioCcas );

        [ Y , ~ ] = funcion_aplica_NBG ( XImagenNBG , medias , desviaciones , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    elseif strcmpi( clasificador , 'LDA' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_LDA.mat" , "espacioCcas" , "matrizCovarianza" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

        XImagenLDA = XImagenEst( : , espacioCcas );

        [ Y , ~ ] = funcion_aplica_LDA ( XImagenLDA , vectorMedias , matrizCovarianza , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    elseif strcmpi( clasificador , 'QDA' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_QDA.mat" , "espacioCcas" , "matricesCovarianzas" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

        XImagenQDA = XImagenEst( : , espacioCcas );

        [ Y , ~ ] = funcion_aplica_QDA ( XImagenQDA , vectorMedias , matricesCovarianzas , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    else
            
        error( "Dicho clasificador no existe en nuestro programa." );
        
    end

    Errores = find( YTest ~= Y );
    numAciertos = N - length( Errores );
    
    if isempty( Errores )

        fprintf( clasificador + " PREDICE SIN FALLOS TODOS LOS OBJETOS DE LA IMAGEN\n" );

    else

        fprintf( clasificador + " PREDICE CON FALLOS " + numAciertos + " DE " + N + " OBJETOS DE LA IMAGEN\n" );

    end

    for i = 1 : N

        figure, imshow(Imagen), hold on;

        title( "Objeto número " + i + ": " + nombresProblema.clases{ Y( i ) } );

        Ib = Ietiq == i;

        IR = Imagen;
        IG = Imagen;
        IB = Imagen;

        IR( Ib ) = 255;
        IG( Ib ) = 255;
        IB( Ib ) = 0;

        Im = cat( 3 , IR , IG , IB );

        imshow( Im );

        hold off;

    end

    for i = 1 : length( Errores ) 

        Ib = Ietiq == Errores( i );

        IR = Imagen;
        IG = Imagen;
        IB = Imagen;

        IR( Ib ) = 255;
        IG( Ib ) = 255;
        IB( Ib ) = 0;

        Im = cat( 3 , IR , IG , IB );

        figure, imshow( Im );
        title( "Salida Real: " + nombresProblema.clases{ YTest( Errores(i) ) } + ...
               " ; Prediccion: " + nombresProblema.clases{ Y( Errores(i) ) } );  
 
    end

end