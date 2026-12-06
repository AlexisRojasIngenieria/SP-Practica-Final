function [ Y_QDA , d ] = funcion_aplica_QDA ( X , vectorMedias , matricesCovarianzas , probabilidadPriori , valoresClases )

    numClases = length( unique( valoresClases ) );
    d = zeros( size( X , 1 ) , numClases );
    Y_QDA = zeros( size( X , 1 ) , 1 );

    for i = 1 : size( X , 1 )

        valorClases = zeros( numClases , 1 );

        for j = 1 : numClases

            valorClases( j ) = - 1/2 * ( X( i , : )' - vectorMedias( : , j ) )' * ( matricesCovarianzas( : , : , j ) )^-1 * ( X( i , : )' - vectorMedias( : , j ) ) - 1/2 * log( det( matricesCovarianzas( : , : , j ) ) ) + log( probabilidadPriori( j ) );

        end

        [ ~ , pos ] = max( valorClases );
        
        Y_QDA( i ) = valoresClases( pos );
        d( i , : ) = valorClases';

    end

end