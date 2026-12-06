function [ vectorMedias , matricesCovarianzas , probabilidadPriori ] = funcion_ajusta_QDA( X , Y )

    clases = unique( Y );

    matricesCovarianzas = zeros( size( X , 2 ) , size( X , 2 ) , length( clases ) );
    vectorMedias = zeros( size( X , 2 ) , size( clases , 1 ) );
    probabilidadPriori = zeros( 1 , length( clases ) );
    
    for i = 1 : length( clases )

        XAux = X( Y == clases(i) , : );

        matricesCovarianzas( : , : , i ) = cov( XAux );

        for j = 1 : size( X , 2 )

            vectorMedias( j , i ) = mean( XAux( : , j ) );

        end

        probabilidadPriori( i ) = size( XAux , 1 ) / size( X , 1 );

    end

end