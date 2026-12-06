function IbFilt = filtra_objetos( Ib , numPix ) 

    [ IEtiq ,  ] = etiquetar( logical( Ib ) , 8 );
    [ X ,  ] = find( calcula_areas( IEtiq ) >= numPix );
    IbFilt = false( size( Ib ) );

    for i = 1 : size( X , 1 )

        IbFilt( IEtiq == X( i , 1 ) ) = 1;

    end

end