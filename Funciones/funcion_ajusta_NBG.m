function [ medias , desviaciones , probabilidadPriori ] = funcion_ajusta_NBG( X , Y )
    
    clases = unique( Y );

    medias = zeros( size( X , 2 ) , size( clases , 1 ) );
    probabilidadPriori = zeros( 1 , length( clases ) );
    desviaciones = medias;

    for i = 1 : length( clases )
    
        XAux = X( Y == clases(i) , : );

        for j = 1 : size( XAux , 2 )

            medias( j , i ) = mean( XAux( : , j ) );

        end

        for j = 1 : size( XAux , 2 )

            desviaciones( j , i ) = std( XAux( : , j ) );

        end

        probabilidadPriori( i ) = size( XAux , 1 ) / size( X , 1 );

    end

end