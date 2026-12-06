% SELECCIONAMOS LOS DESCRIPTORES DEL ALGORITMO KNN:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" );
load( "./02_SeleccionDescriptores/DatosGenerados/datosEntrenamientoValidacion.mat" , "XTrain2" , "YTrain2" , "XVal" , "YVal" );

% Seleccion de descriptores:

[ espacioCcas , Acc ] = funcion_selecciona_predictores_hold_out( XTrain2 , YTrain2 , XVal , YVal , 3 , 6 , "KNN" );

% Evaluacion del rendimiento de dichos predictores mediante LOO:

XTrain = X( : , espacioCcas );
YTrain = Y;
valorK = 0;
Max = -Inf;

for i = 1 : size( XTrain , 1 ) - 1

    YRes = zeros( size( XTrain , 1 ) , 1 );
    k = i;

    for j = 1 : size( XTrain , 1 )

        XTest = XTrain( j , : );
        YAux = YTrain;
        XAux = XTrain;
        
        XAux( j , : ) = [];
        YAux( j ) = [];
    
        YRes( j ) = funcion_knn( XTest , XAux , YAux , k );
    
    end

    AccLOO = sum( YRes == YTrain ) / size( XTrain , 1 );
    
    if Max < AccLOO

        Max = AccLOO;
        valorK = i;

    end

end

AccLOO = Max;

save( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_KNN.mat" , "espacioCcas" , "AccLOO" , "valorK" );

% Finalizamos.