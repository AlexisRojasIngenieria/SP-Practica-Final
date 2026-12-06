% ENTRENAMIENTO CLASIFICADOR QDA:

addpath( "./Funciones" );

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );
load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_QDA.mat" , "espacioCcas" );

% Entrenamos el clasificador LDA:

XTrain = X( : , espacioCcas );
YTrain = Y;

[ vectorMedias , matricesCovarianzas , probabilidadPriori ] = funcion_ajusta_QDA( XTrain , YTrain );

save( "./03_EntrenamientoClasificadores/DatosGenerados/Entrenamiento_QDA.mat" , "espacioCcas" , "matricesCovarianzas" , "nombresProblema" , "probabilidadPriori" , "vectorMedias" );

% Finalizamos.