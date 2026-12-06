function [ vectorMedias , matrizCovarianza , probabilidadPriori ] = funcion_ajusta_LDA ( X , Y )
    
    clases = unique( Y );

    matrizCovarianza = zeros( size( X , 2 ) , size( X , 2 ) );
    vectorMedias = zeros( size( X , 2 ) , size( clases , 1 ) );
    probabilidadPriori = zeros( 1 , length( clases ) );
    
    for i = 1 : length( clases )

        XAux = X( Y == clases(i) , : );

        matrizCovarianza = matrizCovarianza + ( size( XAux , 1 ) - 1 ) * cov( XAux );

        for j = 1 : size( X , 2 )

            vectorMedias( j , i ) = mean( XAux( : , j ) );

        end

        probabilidadPriori( i ) = size( XAux , 1 ) / size( X , 1 );

    end

    matrizCovarianza = matrizCovarianza / ( size( X , 1 ) - length( clases ) );

end