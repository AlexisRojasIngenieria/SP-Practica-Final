% GENERACIÓN DE CONJUNTO DE DATOS INICIAL X-Y:

% Definimos las variables.

addpath( "./Funciones" );

nombreClases = { 'Arandela' , 'Tuerca' , 'AlcayataLisa' , 'AlcayataRosca' , 'TornilloRosca' , 'TornilloCabHex' };
simbolosClases = { '*r' , 'ob' , '+g' , 'xm' , 'sc' , 'dk' };
nombreDescriptores = { 'Circularidad' , 'Excentricidad' , 'Solidez_CHull' , 'Extension_BBox' , 'Extension_BBox_Inv_Rot' , 'Hu1' , 'Hu2' , 'Hu3' , 'Hu4' , 'Hu5' , 'Hu6' , 'Hu7' , 'DF1' , 'DF2' , 'DF3' , 'DF4' , 'DF5' , 'DF6' , 'DF7' , 'DF8' , 'DF9' , 'DF10' , 'NumEuler' };
nombresProblema = [];

nombresProblema.descriptores = nombreDescriptores;
nombresProblema.clases = nombreClases;
nombresProblema.simbolos = simbolosClases;

Ximagen = [];
Yimagen = [];

% Extraemos el valor de los predictories para cada una de las muestras de
% las distintas clases.

for i = 1 : length( nombreClases )

    for j = 1 : 5
            
        Imagen = imread( "./ImagenesPractica/Entrenamiento/" + nombreClases{i} + "0" + j + ".bmp" );
        
        if size( Imagen , 3 ) == 3

            Imagen = rgb2gray( Imagen );

        end

        [ Ietiq , N ] = funcion_segmenta_imagen( Imagen );

        AuxX = funcion_calcula_descriptores_imagen( Ietiq , N );
        AuxY = i * ones( N , 1 );
        
        Ximagen = [ Ximagen ; AuxX ];
        Yimagen = [ Yimagen ; AuxY ];
    end

end

X = Ximagen;
Y = Yimagen;

% Guardamos los datos.

save( "./01_GeneracionDatos/DatosGenerados/conjunto_datos.mat", "X", "Y", "nombresProblema" );

% Finalizado.