CREATE OR REPLACE FUNCTION cyk_parser.cyk(p_string TEXT)
RETURNS BOOLEAN AS $$
DECLARE
    v_token_string TEXT;
    v_longitud INT;
    v_start_symbol TEXT;
    v_resultado TEXT[];
    v_j INT; 
BEGIN
    -- 1. LIMPIEZA
    TRUNCATE cyk_parser.matriz_cyk;
    TRUNCATE cyk_parser.cadena_entrada;

    -- 2. TOKENIZACIÓN CONDICIONAL Y PRE-PROCESAMIENTO
    v_token_string := p_string;
    v_token_string := REGEXP_REPLACE(v_token_string, '\s+', '', 'g'); -- Eliminar espacios

    -- Identificamos el tipo de gramática por su estructura
    IF p_string ~* '\{.*:.*\}' THEN
        -- **CASO 1: GRAMÁTICA JSON** (Espera tokens 's' y 'n')
        v_token_string := REGEXP_REPLACE(v_token_string, '''[^'']*''|"[^"]*"', 's', 'g');
        v_token_string := REGEXP_REPLACE(v_token_string, '[0-9]+', 'n', 'g');
        v_token_string := REGEXP_REPLACE(v_token_string, '[a-zA-Z]+', 's', 'g');
    
    ELSIF p_string ~* '[\+\*\(\)]' THEN
        -- **CASO 2: GRAMÁTICA ARITMÉTICA** (Espera tokens 'D', '+', '*', etc.)
        -- Sustituimos dígitos por 'D'
        v_token_string := REGEXP_REPLACE(v_token_string, '[0-9]+', 'D', 'g');
    
    ELSE
        -- CASO 3: Gramáticas Simples (Ej: 'baaba')
        NULL;
    END IF;

    -- 3. CARGA FINAL DE TOKENS
    v_longitud := LENGTH(v_token_string);
    
    INSERT INTO cyk_parser.cadena_entrada (idx, simbolo)
    SELECT generate_series, substr(v_token_string, generate_series, 1)
    FROM generate_series(1, v_longitud);

    -- 4. OBTENER SÍMBOLO INICIAL
    SELECT parte_izq INTO v_start_symbol 
    FROM cyk_parser.GLC_en_FNC WHERE start = TRUE LIMIT 1;

    IF v_start_symbol IS NULL THEN 
        RAISE EXCEPTION 'No se encontró símbolo inicial (start=true)'; 
    END IF;

    -- 5. EJECUTAR CYK
    FOR v_j IN 1..v_longitud LOOP
        PERFORM cyk_parser.setear_matriz(v_j::SMALLINT); 
    END LOOP;

    -- 6. VERIFICAR RESULTADO
    SELECT x INTO v_resultado 
    FROM cyk_parser.matriz_cyk AS mc
    WHERE mc.i = 1 AND mc.j = v_longitud;

    IF v_resultado IS NULL THEN RETURN FALSE; END IF;
    
    RETURN v_start_symbol = ANY(v_resultado);
END;
$$ LANGUAGE plpgsql;