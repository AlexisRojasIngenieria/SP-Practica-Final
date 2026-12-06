function XImagen = funcion_calcula_extentIR_Hu_DF_imagen( Ietiq , N )

    XImagen = zeros( N , 18 );

    for i = 1 : N

        XImagen( i , 1 ) = funcion_calcula_extent_inv_rot( Ietiq == i );
        XImagen( i , 2 : 8 ) = funcion_calcula_Hu( Ietiq == i );
        XImagen( i , 9 : 18 ) = funcion_calcula_DF( Ietiq == i , 10 );

    end

end