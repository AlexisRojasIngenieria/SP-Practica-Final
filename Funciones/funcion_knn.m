function YTest = funcion_knn ( XTest , XTrain , YTrain , k )

    YTest = zeros( size( XTest , 1) , 1 );
    clases = unique( YTrain );

    for i = 1 : size( XTest , 1)

        diferencias = XTrain - repmat( XTest( i , : ) , size( XTrain , 1 ) , 1 );
        distancias = sqrt( sum( diferencias.^2 , 2 ) );
        [ ~ , posiciones ] = sort( distancias );

        vecinos = YTrain( posiciones( 1 : k ) );
        cuenta = zeros( length( clases ) , 1 );

        for j = 1 : length( clases )
            cuenta(j) = sum( vecinos == clases( j ) );
        end

        [ Max , posMax ] = max( cuenta );
        numMaximos = sum( cuenta == Max );

        if numMaximos > 1

            clasesEmpatadas = clases( cuenta == Max );
            j = 1;

            while YTest(i) == 0 && j <= k

                if ismember( vecinos(j) , clasesEmpatadas )

                    YTest(i) = vecinos(j);

                end

                j = j + 1;

            end

        else

            YTest(i) = clases( posMax );

        end

    end

end