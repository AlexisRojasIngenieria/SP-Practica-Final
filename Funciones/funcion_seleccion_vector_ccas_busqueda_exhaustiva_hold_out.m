function [ espacioCCas , Acc ] = funcion_seleccion_vector_ccas_busqueda_exhaustiva_hold_out( XTrain , YTrain , XVal , YVal , dim , clasificador )

    valoresClases = unique( YTrain )';
    comb = combnk( 1 : 22 , dim );
    Max = -Inf;

    for i = 1 : size( comb , 1 )

        XTrainAux = [];
        XValAux = [];

        for j = 1 : size( comb , 2 )
            
            XTrainAux = [ XTrainAux , XTrain( : , comb( i , j ) ) ];
            XValAux = [ XValAux , XVal( : , comb( i , j ) ) ];
            
        end 
        
        if strcmpi( clasificador , 'KNN' )

            YRes = funcion_knn ( XValAux , XTrainAux , YTrain , 7 );

        elseif strcmpi( clasificador , 'NBG' )
        
            [ medias , desviaciones , probabilidadPriori ] = funcion_ajusta_NBG( XTrainAux , YTrain );
            [ YRes , ~ ] = funcion_aplica_NBG ( XValAux , medias , desviaciones , probabilidadPriori , valoresClases );

        elseif strcmpi( clasificador , 'LDA' )
        
            [ vectorMedias , matrizCovarianza , probabilidadPriori ] = funcion_ajusta_LDA ( XTrainAux , YTrain );
            [ YRes , ~ ] = funcion_aplica_LDA ( XValAux , vectorMedias , matrizCovarianza , probabilidadPriori , valoresClases );

        elseif strcmpi( clasificador , 'QDA' )
        
            [ vectorMedias , matricesCovarianzas , probabilidadPriori ] = funcion_ajusta_QDA( XTrainAux , YTrain );
            [ YRes , ~ ] = funcion_aplica_QDA ( XValAux , vectorMedias , matricesCovarianzas , probabilidadPriori , valoresClases );

        else
            
            error( "Dicho clasificador no existe en nuestro programa." );
        
        end

        tasaAcierto = sum( YRes == YVal ) / size( YVal , 1 );

        if Max < tasaAcierto

            espacioCCas = comb( i , : );
            Max = tasaAcierto;

        end

    end

    Acc = Max;

end