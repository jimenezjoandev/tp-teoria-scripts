CREATE OR REPLACE FUNCTION cyk_parser.setear_matriz(p_longitud smallint)
RETURNS void
LANGUAGE plpgsql
AS $function$
DECLARE
    n_string INTEGER; 
BEGIN
    SELECT COUNT(*) INTO n_string FROM cyk_parser.cadena_entrada;
    
    IF p_longitud > n_string THEN
        RETURN;
    END IF;

    -- INICIALIZACIÓN (Longitud j = 1)
    IF p_longitud = 1 THEN
        INSERT INTO cyk_parser.matriz_cyk (i, j, x)
        SELECT 
            CE.idx, 
            1 AS j,
            COALESCE(ARRAY_AGG(GF.parte_izq), '{}'::TEXT[]) 
        FROM 
            cyk_parser.cadena_entrada CE
        LEFT JOIN 
            cyk_parser.GLC_en_FNC GF
            ON CE.simbolo::TEXT = GF.parte_der1::TEXT
            AND GF.tipo_produccion = 1
        GROUP BY CE.idx;

    -- INDUCCIÓN (Longitud j > 1)
    ELSE
        INSERT INTO cyk_parser.matriz_cyk (i, j, x)
        SELECT 
            MB.i, 
            p_longitud AS j,
            ARRAY_AGG(DISTINCT GF.parte_izq) 
        FROM 
            cyk_parser.matriz_cyk MB
        JOIN 
            cyk_parser.matriz_cyk MC
            ON MB.i + MB.j = MC.i  
        JOIN 
            cyk_parser.GLC_en_FNC GF
            ON GF.tipo_produccion = 2 
        WHERE 
            MB.j + MC.j = p_longitud  
            AND GF.parte_der1 = ANY(MB.x)
            AND GF.parte_der2 = ANY(MC.x)
        GROUP BY MB.i;

    END IF;

END;
$function$;