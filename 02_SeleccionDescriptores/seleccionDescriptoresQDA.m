% SELECCIONAMOS LOS DESCRIPTORES DEL ALGORITMO QDA:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" );
load( "./02_SeleccionDescriptores/DatosGenerados/datosEntrenamientoValidacion.mat" , "XTrain2" , "YTrain2" , "XVal" , "YVal" );

% Seleccion de descriptores:

[ espacioCcas , Acc ] = funcion_selecciona_predictores_hold_out( XTrain2 , YTrain2 , XVal , YVal , 3 , 6 , "QDA" );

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
    
        [ vectorMedias , matricesCovarianzas , probabilidadPriori ] = funcion_ajusta_QDA( XAux , YAux );
        [ YRes( i ) , ~ ] = funcion_aplica_QDA ( XTest , vectorMedias , matricesCovarianzas , probabilidadPriori , 1 : 6 );
    
end

AccLOO = sum( YRes == YTrain ) / size( XTrain , 1 );

save( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_QDA.mat" , "espacioCcas" , "AccLOO" );

% Finalizamos.