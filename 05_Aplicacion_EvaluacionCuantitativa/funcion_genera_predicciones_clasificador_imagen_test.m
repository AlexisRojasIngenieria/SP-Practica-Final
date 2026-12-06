function [ salidasReales , predicciones ] = funcion_genera_predicciones_clasificador_imagen_test( numeroImagenTest , clasificador )

    load( "./01_GeneracionDatos/DatosGenerados/datos_estandarizacion.mat" , "M" , "D" );
    load( "./ImagenesPractica/Test/YTest0" + numeroImagenTest + ".mat" , "YTest" );

    Imagen = imread( "./ImagenesPractica/Test/Test0" + numeroImagenTest + ".bmp" );
    salidasReales = YTest;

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

        predicciones = funcion_knn ( XImagenKNN , XTrain , YTrain , K );

    elseif strcmpi( clasificador , 'NBG' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_NBG.mat" , "desviaciones" , "espacioCcas" , "medias" , "nombresProblema" , "probabilidadPriori" );

        XImagenNBG = XImagenEst( : , espacioCcas );

        [ predicciones , ~ ] = funcion_aplica_NBG ( XImagenNBG , medias , desviaciones , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    elseif strcmpi( clasificador , 'LDA' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_LDA.mat" , "espacioCcas" , "matrizCovarianza" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

        XImagenLDA = XImagenEst( : , espacioCcas );

        [ predicciones , ~ ] = funcion_aplica_LDA ( XImagenLDA , vectorMedias , matrizCovarianza , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    elseif strcmpi( clasificador , 'QDA' )
        
        load( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_QDA.mat" , "espacioCcas" , "matricesCovarianzas" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

        XImagenQDA = XImagenEst( : , espacioCcas );

        [ predicciones , ~ ] = funcion_aplica_QDA ( XImagenQDA , vectorMedias , matricesCovarianzas , probabilidadPriori , 1 : length( nombresProblema.clases ) );

    else
            
        error( "Dicho clasificador no existe en nuestro programa." );
        
    end

end