function Ibin = otsu( Imagen )

    [ histograma , niveles ] = imhist( Imagen );
    N = numel( Imagen ) ;
    p = histograma / N;
    maxVarianza = 0;
    Umbral = 0;
    media = 0;

    for i = 1 : size( histograma , 1 )

        media = media + niveles(i) * p(i);

    end

    for i = 1 : size( histograma , 1 )

        mediaK = zeros( 2 , 1 );
        N1 = 0;
        N2 = 0;

        for j = 1 : i

            N1 = N1 + histograma(j);

        end

        for j = i + 1 : size( histograma , 1 )

            N2 = N2 + histograma(j);

        end

        if N1 ~= 0 && N2 ~= 0
        
            w = [ N1 / N ; N2 / N ];
            
            for j = 1 : i
                
                mediaK(1) = mediaK(1) + ( niveles(j) * histograma(j) );

            end
            
            mediaK(1) = mediaK(1) / N1;
            
            for j = i + 1 : size( histograma , 1 )
                
                mediaK(2) = mediaK(2) + ( niveles(j) * histograma(j) );
            
            end
            
            mediaK(2) = mediaK(2) / N2;
            
            varianza = w(1) * ( mediaK(1) - media )^2 + w(2) * ( mediaK(2) - media )^2;
             
            if varianza > maxVarianza
                
                Umbral = niveles(i);
                maxVarianza = varianza;
            
            end

        end

    end

    Ibin = Imagen > Umbral;

end