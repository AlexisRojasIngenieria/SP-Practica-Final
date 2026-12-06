% ENTRENAMIENTO CLASIFICADOR KNN:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );
load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_KNN.mat" , "espacioCcas" , "valorK" );

% Entrenamos el clasificador knn:

XTrain = X( : , espacioCcas );
YTrain = Y;
K = valorK;

save( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_KNN.mat" , "espacioCcas" , "K" , "nombresProblema" , "XTrain" , "YTrain" );

% Finalizamos.