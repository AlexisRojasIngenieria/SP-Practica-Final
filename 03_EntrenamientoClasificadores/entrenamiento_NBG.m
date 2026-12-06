% ENTRENAMIENTO CLASIFICADOR NBG:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );
load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_NBG.mat" , "espacioCcas" );

% Entrenamos el clasificador Naive-Bayes Gaussiano:

XTrain = X( : , espacioCcas );
YTrain = Y;

[ medias , desviaciones , probabilidadPriori ] = funcion_ajusta_NBG( XTrain , YTrain );

save( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_NBG.mat" , "desviaciones" , "espacioCcas" , "medias" , "nombresProblema" , "probabilidadPriori" );

% Finalizamos.