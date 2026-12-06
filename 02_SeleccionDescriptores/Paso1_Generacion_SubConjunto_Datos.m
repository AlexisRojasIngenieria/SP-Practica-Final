% GENERAMOS LOS SUBCONJUNTOS DE ENTRENAMIENTO Y VALIDACION:

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" );

% Division del conjunto de entrenamiento:

[ XTrain2 , YTrain2 , XVal , YVal ] = funcion_genera_division_estratificada_conjunto_X_Y( X , Y , 70 );

save( "./02_SeleccionDescriptores/DatosGenerados/datosEntrenamientoValidacion.mat" , "XTrain2" , "YTrain2" , "XVal" , "YVal" );

% Finalizado