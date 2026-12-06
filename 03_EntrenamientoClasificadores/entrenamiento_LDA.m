% ENTRENAMIENTO CLASIFICADOR LDA:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );
load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_LDA.mat" , "espacioCcas" );

% Entrenamos el clasificador LDA:

XTrain = X( : , espacioCcas );
YTrain = Y;

[ vectorMedias , matrizCovarianza , probabilidadPriori ] = funcion_ajusta_LDA ( XTrain , YTrain );

save( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_LDA.mat" , "espacioCcas" , "matrizCovarianza" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

% Finalizamos.