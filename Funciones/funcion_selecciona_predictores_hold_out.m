function [ espacioCcas , Acc ] = funcion_selecciona_predictores_hold_out( XTrain , YTrain , XVal , YVal , dimIni , dim , clasificador )

    % Seleccionamos los tres descriptores que mejor funcionan para k = 7
    % mediante fuerza bruta:

    [ espacioCcasIni , AccIni ] = funcion_seleccion_vector_ccas_busqueda_exhaustiva_hold_out( XTrain , YTrain , XVal , YVal , dimIni , clasificador );

    % Seleccionamos los 3 descriptores restantes que mejor funcionan para k = 7
    % mediante busqueda hacia delante:

    [ espacioCcas , Acc ] = funcion_seleccion_vector_ccas_busqueda_hacia_delante_hold_out( XTrain , YTrain , XVal , YVal , dim , espacioCcasIni , AccIni , clasificador );

end