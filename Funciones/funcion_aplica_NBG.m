function [ Y_NBG , d ] = funcion_aplica_NBG ( X , medias , desviaciones , probabilidadPriori , valoresClases )

    numClases = length( unique( valoresClases ) );
    d = zeros( size( X , 1 ) , numClases );
    Y_NBG = zeros( size( X , 1 ) , 1 );
    numPredictores = size( X , 2 );

    for i = 1 : size( X , 1 )

        valorClases = zeros( numClases , 1 );

        for j = 1 : numClases

            valorClases( j ) = probabilidadPriori( j );

            for k = 1 : numPredictores

                valorClases( j ) = valorClases( j ) * ( 1 / ( sqrt( 2*pi ) * desviaciones( k , j ) ) * exp( - ( X( i , k ) - medias( k , j ) )^2 / ( 2 * ( desviaciones( k , j ) )^2 ) ) );

            end

        end

        [ ~ , pos ] = max( valorClases );
        
        Y_NBG( i ) = valoresClases( pos );
        d( i , : ) = valorClases';

    end

end