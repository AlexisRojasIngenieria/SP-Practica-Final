function [ IEtiq , Num_Etiq ] = etiquetar ( Ib , conn )

    Tam = size( Ib );
    Contador = 0;

    Ib_ext = zeros( Tam( 1 ) + 2 , Tam( 2 ) + 2 );
    Ib_ext( 2 : size( Ib_ext , 1 ) - 1 , 2 : size( Ib_ext , 2 ) - 1 ) = Ib;

    for i = 2 : Tam( 2 ) + 1

        for j = 2 : Tam( 1 ) + 1

            if Ib_ext( j , i ) == 1
            
                Contador = Contador + 1;
                Ib_ext( j , i ) = Contador;

            else

                Ib_ext( j , i ) = 0;

            end

        end

    end

    intercambio1 = true;
    intercambio2 = true;

    while intercambio1 == true || intercambio2 == true

        intercambio1 = false;

        for i = 2 : Tam( 2 ) + 1

            for j = 2 : Tam( 1 ) + 1
                
                if Ib_ext( j , i ) ~= 0
                    
                    if conn == 4

                        Vecinos = [ Ib_ext( j - 1 : j + 1 , i ) ; Ib_ext( j , i - 1 : i + 1 )' ];
                        Min = EtiquetaMin(  Vecinos(:)' , 4 );

                    else
                        
                        Vecinos = Ib_ext( j - 1 : j + 1 , i - 1 : i + 1 );
                        Min = EtiquetaMin( Vecinos(:)' , 8 );
                        
                    end
                    
                    if Min ~= Ib_ext( j , i )
                        
                        Ib_ext( j , i ) = Min;
                        intercambio1 = true;
                    
                    end  

                end
            
            end
        
        end

        intercambio2 = false;

        for i = Tam( 2 ) + 1 : -1 : 2

            for j = Tam( 1 ) + 1 : -1 : 2

                if Ib_ext( j , i ) ~= 0
                    
                    if conn == 4

                        Vecinos = [ Ib_ext( j - 1 : j + 1 , i ) ; Ib_ext( j , i - 1 : i + 1 )' ];
                        Min = EtiquetaMin(  Vecinos(:)' , 4 );

                    else
                        
                        Vecinos = Ib_ext( j - 1 : j + 1 , i - 1 : i + 1 );
                        Min = EtiquetaMin( Vecinos(:)' , 8 );
                        
                    end

                    if Min ~= Ib_ext( j , i )
                        
                        Ib_ext( j , i ) = Min;
                        intercambio2 = true;
                    
                    end

                end
            
            end
        
        end

    end

    IEtiq = Ib_ext( 2 : Tam( 1 ) + 1 , 2 : Tam( 2 ) + 1 );
    Num_Etiq = length ( unique( IEtiq ) ) - 1;
    Etiquetas = unique( IEtiq )';
    Etiquetas = Etiquetas( Etiquetas ~= 0 );

    for i = 1 : Num_Etiq

        IEtiq( IEtiq == Etiquetas( 1 , i ) ) = i;

    end

end

function Min = EtiquetaMin( Vect_Colum , Tam_Vect )

    Min = Inf;

    for i = 1 : Tam_Vect

        if Min > Vect_Colum( 1 , i ) && Vect_Colum( 1 , i ) ~= 0

            Min = Vect_Colum( 1 , i );

        end

    end

end