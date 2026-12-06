% GENERACIÓN DE CONJUNTO DE DATOS ESTANDARIZADOS:

load( "./01_GeneracionDatos/DatosGenerados/conjunto_datos.mat", "X", "Y", "nombresProblema" );

% Definimos las variables.

M = zeros( 1 , 22 );
D = zeros( 1 , 22 );
Z = X;

% Calculamos el vector de medias.

for i = 1 : size( X , 1 )

    for j = 1 : 22

        M( j ) = M( j ) + X( i , j );

    end

end

M( 1 : 22 ) = M( 1 : 22 ) / size( X , 1 );

% Calculamos la desviacion tipica de cada descriptor.

for i = 1 : size( X , 1 )

    for j = 1 : 22

        D( j ) = D( j ) + ( X( i , j ) - M( j ) )^2;

    end

end

D( 1 : 22 ) = sqrt( D( 1 : 22 ) / ( size( X , 1 ) - 1 ) );

% Calculamos Z.

for i = 1 : size( X , 1 )

    for j = 1 : 22

        Z( i , j ) = ( Z( i , j ) - M( j ) ) / D( j );

    end

end

X = Z;

% Guardamos los datos.

save( "./01_GeneracionDatos/DatosGenerados/conjunto_datos_estandarizados.mat" , "X" , "Y" , "nombresProblema" );
save( "./01_GeneracionDatos/DatosGenerados/datos_estandarizacion.mat" , "M" , "D" );

% Finalizamos.