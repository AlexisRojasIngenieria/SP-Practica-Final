function [ d1 , d2 , d12 ] = funcion_calcula_d1_d2_d12_QDA_2Clases_2_3_Dim( X , Y )

    if length( unique( Y ) ) ~= 2 || ( size( X , 2 ) ~= 2 && size( X , 2 ) ~= 3 )

        error( 'La funcion solo esta definida para problemas de 2 clases y 2 o 3 predictores.' );
    
    else

        [ vectorMedias , matricesCovarianzas , probabilidadPriori ] = funcion_ajusta_QDA( X , Y );

        if size( X , 2 ) == 2

            syms x1 x2 real;
            x = [ x1 ; x2 ];

        else
        
            syms x1 x2 x3 real
            x = [ x1 ; x2 ; x3 ];

        end

        S1 = matricesCovarianzas( : , : , 1 );
        p1 = probabilidadPriori( 1 );
        m1 = vectorMedias( : , 1 );

        S2 = matricesCovarianzas( : , : , 2 );
        p2 = probabilidadPriori( 2 );
        m2 = vectorMedias( : , 2 );
       
        d1 = -1/2 * ( x - m1 )' * ( S1 )^-1 * ( x - m1 ) - 1/2 * log( det( S1 ) ) + log( p1 );
        d2 = -1/2 * ( x - m2 )' * ( S2 )^-1 * ( x - m2 ) - 1/2 * log( det( S2 ) ) + log( p2 );

        d12 = simplify( d1 - d2 );
        d1 = simplify( d1 );
        d2 = simplify( d2 );

    end

end