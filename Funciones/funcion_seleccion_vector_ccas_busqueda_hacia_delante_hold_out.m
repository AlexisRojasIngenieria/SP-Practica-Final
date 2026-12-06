function [ espacioCcas , Acc ] = funcion_seleccion_vector_ccas_busqueda_hacia_delante_hold_out( XTrain , YTrain , XVal , YVal , dim , espacioCcasIni , AccIni , clasificador )

    descriptores = setdiff( 1 : 22 , espacioCcasIni );
    valoresClases = unique( YTrain )';
    espacioCcas = espacioCcasIni;
    Acc = AccIni;

    while length( espacioCcas ) < dim
    
        mejorDescriptor = [];
        Max = -Inf;

        for i = 1 : length( descriptores )

            espacioCcasAux = espacioCcas;
            espacioCcasAux = [ espacioCcasAux , descriptores( i ) ];

            XTrainAux = XTrain( : , espacioCcasAux );
            XValAux = XVal( : , espacioCcasAux );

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

                mejorDescriptor = descriptores( i );
                Max = tasaAcierto;
            
            end

        end

        descriptores( descriptores == mejorDescriptor ) = [ ];
        espacioCcas = [ espacioCcas , mejorDescriptor ];
        Acc = Max;

    end

end