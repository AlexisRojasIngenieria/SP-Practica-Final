% GENERACIÓN DE LOS VECTORES DE PREDICCION Y REALES:

addpath( "./Funciones" );

% Evaluamos cada una de las imagenes para obtener los vectores de
% prediccion y reales de los objetos que componen la imagen.

numImagenesTest = length( dir( "./ImagenesPractica/Test/Test*.bmp" ) );
tecnicasClasificacion = { 'KNN' , 'NBG' , 'LDA' , 'QDA' };
YR = [];
YP = [];

for i = 1 : numImagenesTest

    YAux = [];

    [ salidasReales , predicciones ] = funcion_genera_predicciones_clasificador_imagen_test( i , tecnicasClasificacion{ 1 } );
    
    YAux = [ YAux ; predicciones ];
    YR = [ YR ; salidasReales ];

    [ ~ , predicciones ] = funcion_genera_predicciones_clasificador_imagen_test( i , tecnicasClasificacion{ 2 } );
    
    YAux = [ YAux , predicciones ];

    [ ~ , predicciones ] = funcion_genera_predicciones_clasificador_imagen_test( i , tecnicasClasificacion{ 3 } );
    
    YAux = [ YAux , predicciones ];

    [ ~ , predicciones ] = funcion_genera_predicciones_clasificador_imagen_test( i , tecnicasClasificacion{ 4 } );

    YAux = [ YAux , predicciones ];

    YP = [ YP ; YAux ];

end

save( "./05_Aplicacion_EvaluacionCuantitativa/DatosGenerados/salidasReales_salidasPredichas.mat" , "YR" , "YP" , "tecnicasClasificacion" );

% Finalizado.