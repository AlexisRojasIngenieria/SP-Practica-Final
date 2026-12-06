% SELECCIONAMOS LOS DESCRIPTORES DEL ALGORITMO NBG:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" );
load( "./02_SeleccionDescriptores/DatosGenerados/datosEntrenamientoValidacion.mat" , "XTrain2" , "YTrain2" , "XVal" , "YVal" );

% Seleccion de descriptores:

[ espacioCcas , Acc ] = funcion_selecciona_predictores_hold_out( XTrain2 , YTrain2 , XVal , YVal , 3 , 6 , "NBG" );

% Evaluacion del rendimiento de dichos predictores mediante LOO:

YRes = zeros( size( X , 1 ) , 1 );
XTrain = X( : , espacioCcas );
YTrain = Y;

for i = 1 : size( X , 1 )

        XTest = XTrain( i , : );
        YAux = YTrain;
        XAux = XTrain;
        
        XAux( i , : ) = [];
        YAux( i ) = [];
    
        [ medias , desviaciones , probabilidadPriori ] = funcion_ajusta_NBG( XAux , YAux );
        [ YRes( i ) , ~ ] = funcion_aplica_NBG ( XTest , medias , desviaciones , probabilidadPriori , 1 : 6 );
    
end

AccLOO = sum( YRes == YTrain ) / size( XTrain , 1 );

save( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_NBG.mat" , "espacioCcas" , "AccLOO" );

% Finalizamos.