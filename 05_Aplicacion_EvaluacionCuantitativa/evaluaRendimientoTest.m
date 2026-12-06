% EVALUACION DEL RENDIMIENTO EN LOS CASOS DE TEST:

% Generamos la tabla de resultados con la tasa de acierto:

load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_KNN.mat" , "AccLOO" );
AccTrainLOO_KNN = AccLOO;

load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_NBG.mat" , "AccLOO" );
AccTrainLOO_NBG = AccLOO;

load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_LDA.mat" , "AccLOO" );
AccTrainLOO_LDA = AccLOO;

load( "./02_SeleccionDescriptores/DatosGenerados/espacioCCas_QDA.mat" , "AccLOO" );
AccTrainLOO_QDA = AccLOO;

AccTrainLOO = [ AccTrainLOO_KNN , AccTrainLOO_NBG , AccTrainLOO_LDA , AccTrainLOO_QDA ];

load( "./05_Aplicacion_EvaluacionCuantitativa/DatosGenerados/salidasReales_salidasPredichas.mat" , "YR" , "YP" , "tecnicasClasificacion" );
AccTest = zeros( 1 , length( tecnicasClasificacion ) );

for i = 1 : length( tecnicasClasificacion )

    AccTest( i ) = sum( YP( : , i ) == YR ) / length( YR );

end

datosAcc = [AccTrainLOO; AccTest];

T = array2table(datosAcc);
T.Properties.RowNames = {'Train LOO', 'Test'};
T.Properties.VariableNames = tecnicasClasificacion;

clc

disp("Datos de rendimiento - Acc");
disp(T);

% Generamos la matriz de confusion de cada clasificador:

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos.mat" , "nombresProblema" );
nombreClases = nombresProblema.clases;

for i = 1 : length( tecnicasClasificacion )
    
    YP_i = YP( : , i );
    cm = confusionmat( YR , YP_i );

    figure
    
    confChart = confusionchart( cm , nombreClases );
    confChart.XLabel = 'Clase Predicha';
    confChart.YLabel = 'Clase Real';
    confChart.Title = [ 'Matriz de Confusión - ' tecnicasClasificacion{ i } ];
    confChart.RowSummary = 'row-normalized';
    confChart.ColumnSummary = 'column-normalized';

end

% Finalizado.