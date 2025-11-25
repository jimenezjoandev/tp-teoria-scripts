CREATE OR REPLACE FUNCTION cyk_parser.setear_matriz(p_longitud smallint)
RETURNS void
LANGUAGE plpgsql
AS $function$
DECLARE
    n_string INTEGER; 
BEGIN
    -- Obtener límite
    SELECT COUNT(*) INTO n_string FROM cyk_parser.cadena_entrada;
    
    IF p_longitud > n_string THEN
        RETURN;
    END IF;

    -- ------------------------------------------------------------
    -- PASO 1: INICIALIZACIÓN (Longitud j = 1) - REGLAS TIPO 1
    -- ------------------------------------------------------------
    IF p_longitud = 1 THEN
        INSERT INTO cyk_parser.matriz_cyk (i, j, x)
        SELECT 
            CE.idx, 
            1 AS j,
            -- Agrupa todas las variables que producen este token (ej: VAL -> s, T_S -> s)
            COALESCE(ARRAY_AGG(GF.parte_izq), '{}'::TEXT[]) 
        FROM 
            cyk_parser.cadena_entrada CE
        LEFT JOIN 
            cyk_parser.GLC_en_FNC GF
            -- Coincidencia directa: Token de entrada vs Terminal de la regla
            ON CE.simbolo::TEXT = GF.parte_der1::TEXT
            AND GF.tipo_produccion = 1 -- Solo reglas terminales (A -> a)
        GROUP BY CE.idx;

    -- ------------------------------------------------------------
    -- PASO 2: INDUCCIÓN (Longitud j > 1) - REGLAS TIPO 2
    -- ------------------------------------------------------------
    ELSE
        INSERT INTO cyk_parser.matriz_cyk (i, j, x)
        SELECT 
            MB.i, 
            p_longitud AS j,
            -- Recolecta las variables A que cumplen A -> BC
            ARRAY_AGG(DISTINCT GF.parte_izq) 
        FROM 
            cyk_parser.matriz_cyk MB -- Parte Izquierda (B)
        JOIN 
            cyk_parser.matriz_cyk MC -- Parte Derecha (C)
            -- Condición de Adyacencia: C empieza donde B termina
            ON MB.i + MB.j = MC.i  
        JOIN 
            cyk_parser.GLC_en_FNC GF -- Reglas Binarias
            ON GF.tipo_produccion = 2 
        WHERE 
            -- Condición de Longitud: La suma de las partes da la longitud actual
            MB.j + MC.j = p_longitud  
            -- Verificación: B está en la celda izquierda Y C está en la celda derecha
            AND GF.parte_der1 = ANY(MB.x)
            AND GF.parte_der2 = ANY(MC.x)
        GROUP BY MB.i;

    END IF;

END;
$function$;