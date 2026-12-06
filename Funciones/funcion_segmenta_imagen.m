function [ Ietiq , N ] = funcion_segmenta_imagen( I )

    Ib = otsu( I );
    Ib = filtra_objetos( Ib , 250 );
    [ Ietiq , N ] = etiquetar( Ib , 8 );

end