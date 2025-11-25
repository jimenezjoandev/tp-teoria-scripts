CREATE OR REPLACE FUNCTION cyk_parser.cyk(p_string TEXT)
RETURNS BOOLEAN AS $$
DECLARE
    v_token_string TEXT;
    v_longitud INT;
    v_start_symbol TEXT;
    v_resultado TEXT[];
    v_j INT; -- Renombramos 'j' a 'v_j' para evitar ambigüedad con la columna
BEGIN
    -- 1. LIMPIEZA
    TRUNCATE cyk_parser.matriz_cyk;
    TRUNCATE cyk_parser.cadena_entrada;

    -- 2. TOKENIZACIÓN (Simulación de Lexer)
    v_token_string := p_string;
    
    -- Eliminar espacios
    v_token_string := REGEXP_REPLACE(v_token_string, '\s+', '', 'g');
    
    -- Reemplazar strings ('...' o "...") por 's'
    v_token_string := REGEXP_REPLACE(v_token_string, '''[^'']*''|"[^"]*"', 's', 'g');
    
    -- Reemplazar números por 'n'
    v_token_string := REGEXP_REPLACE(v_token_string, '[0-9]+', 'n', 'g');

    -- Calcular longitud
    v_longitud := LENGTH(v_token_string);

    -- Insertar en cadena_entrada
    INSERT INTO cyk_parser.cadena_entrada (idx, simbolo)
    SELECT generate_series, substr(v_token_string, generate_series, 1)
    FROM generate_series(1, v_longitud);

    -- 3. OBTENER SÍMBOLO INICIAL
    SELECT parte_izq INTO v_start_symbol 
    FROM cyk_parser.GLC_en_FNC WHERE start = TRUE LIMIT 1;

    IF v_start_symbol IS NULL THEN 
        RAISE EXCEPTION 'No se encontró símbolo inicial (start=true)'; 
    END IF;

    -- 4. EJECUTAR CYK
    -- Usamos v_j aquí
    FOR v_j IN 1..v_longitud LOOP
        PERFORM cyk_parser.setear_matriz(v_j::SMALLINT);
    END LOOP;

    -- 5. VERIFICAR RESULTADO
    -- Ahora 'j' se refiere solo a la columna de la tabla
    SELECT x INTO v_resultado 
    FROM cyk_parser.matriz_cyk 
    WHERE i = 1 AND j = v_longitud;

    IF v_resultado IS NULL THEN RETURN FALSE; END IF;
    
    RETURN v_start_symbol = ANY(v_resultado);
END;
$$ LANGUAGE plpgsql;