function XImagen = funcion_calcula_descriptores_imagen( Ietiq , N )

    XImagen = zeros( N , 23 );

    for i = 1 : N

        Ib = Ietiq == i;

        XImagen( i , 1 ) = regionprops( Ib , "Circularity" ).Circularity;
        XImagen( i , 2 ) = regionprops( Ib , "Eccentricity" ).Eccentricity;
        XImagen( i , 3 ) = regionprops( Ib , "Solidity" ).Solidity;
        XImagen( i , 4 ) = regionprops( Ib , "Extent" ).Extent;
        XImagen( i , 23 ) = regionprops( Ib , "EulerNumber" ).EulerNumber;

    end

    XImagen( 1 : N , 5 : 22 ) = funcion_calcula_extentIR_Hu_DF_imagen( Ietiq , N );

end