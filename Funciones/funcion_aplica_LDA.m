function [ Y_LDA , d ] = funcion_aplica_LDA ( X , vectorMedias , matrizCovarianza , probabilidadPriori , valoresClases )

    numClases = length( unique( valoresClases ) );
    d = zeros( size( X , 1 ) , numClases );
    Y_LDA = zeros( size( X , 1 ) , 1 );

    for i = 1 : size( X , 1 )

        valorClases = zeros( numClases , 1 );

        for j = 1 : numClases

            valorClases( j ) = - 1/2 * ( X( i , : )' - vectorMedias( : , j ) )' * ( matrizCovarianza( : , : ) )^-1 * ( X( i , : )' - vectorMedias( : , j ) ) + log( probabilidadPriori( j ) );

        end

        [ ~ , pos ] = max( valorClases );
        
        Y_LDA( i ) = valoresClases( pos );
        d( i , : ) = valorClases';

    end

end