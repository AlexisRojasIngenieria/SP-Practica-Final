% REPRESENTACIÓN DE DATOS: HISTOGRAMAS Y DIAGRAMAS DE CAJA

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );

nombreDescriptores = nombresProblema.descriptores;
numClases = length( nombresProblema.clases );
nombreClases = nombresProblema.clases;
codifClases = 1 : numClases;

% No se representa NumEuler

numDescriptores = 22;
numMuestras = size(X,1);

% Representacion de los datos en el espacio de caracteristicas:

for j = 1 : 2 : numDescriptores

    espacioCcas = [ j , j + 1 ];
    funcion_representa_datos( X , Y , espacioCcas , nombresProblema );

end

% Histograma y diagrama de cajas:

for j = 1 : numDescriptores

    vMin = min(X(:,j));
    vMax = max(X(:,j));
    
    hFigure = figure;
    hold on;

    bpFigure = figure;
    hold on;
    
    for i = 1:numClases

        Xij = X(Y == codifClases(i), j);

        figure(hFigure);
        subplot(numClases, 1, i);
        hist(Xij);
        xlabel(nombreDescriptores{j});
        ylabel('Histograma');
        axis([vMin vMax 0 numMuestras/4]);
        title(nombreClases{i});

        figure(bpFigure);
        subplot(1, numClases, i);
        boxplot(Xij);
        xlabel('Diagrama de Caja');
        ylabel(nombreDescriptores{j});
        axis([0 2 vMin vMax]);
        title(nombreClases{i});

    end
    
end

% Finalizado