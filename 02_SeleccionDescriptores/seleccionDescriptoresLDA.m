% SELECCIONAMOS LOS DESCRIPTORES DEL ALGORITMO LDA:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" );
load( "./02_SeleccionDescriptores/DatosGenerados/datosEntrenamientoValidacion.mat" , "XTrain2" , "YTrain2" , "XVal" , "YVal" );

% Seleccion de descriptores:

[ espacioCcas , Acc ] = funcion_selecciona_predictores_hold_out( XTrain2 , YTrain2 , XVal , YVal , 3 , 6 , "LDA" );

% Evaluacion del rendimiento de dichos predictores mediante LOO:

YRes = zeros( size( X , 1 ) , 1 );
XTrain = X( : , espacioCcas );
YTrain = Y;

for i = 1 : size( XTrain , 1 )

        XTest = XTrain( i , : );
        YAux = YTrain;
        XAux = XTrain;
        
        XAux( i , : ) = [];
        YAux( i ) = [];
    
        [ vectorMedias , matrizCovarianza , probabilidadPriori ] = funcion_ajusta_LDA ( XAux , YAux );
        [ YRes( i ) , ~ ] = funcion_aplica_LDA ( XTest , vectorMedias , matrizCovarianza , probabilidadPriori , 1 : 6 );
    
end

AccLOO = sum( YRes == YTrain ) / size( XTrain , 1 );

save( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_LDA.mat" , "espacioCcas" , "AccLOO" );

% Finalizamos.