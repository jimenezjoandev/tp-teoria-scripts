TRUNCATE cyk_parser.GLC_en_FNC;

INSERT INTO cyk_parser.GLC_en_FNC 
(start, parte_izq, parte_der1, parte_der2, tipo_produccion)
VALUES
(TRUE,  'E', 'E', 'X1', 2),        -- E -> E X1
(FALSE, 'X1', 'A_MAS', 'T', 2),    -- X1 -> + T
(FALSE, 'T', 'T', 'X2', 2),        -- T -> T X2
(FALSE, 'X2', 'A_POR', 'F', 2),    -- X2 -> * F
(FALSE, 'F', 'A_PAR_A', 'X3', 2),  -- F -> ( X3
(FALSE, 'X3', 'E', 'A_PAR_C', 2),  -- X3 -> E )
(FALSE, 'E', 'F', '', 1),          -- E -> F (E puede derivar un Factor)
(FALSE, 'T', 'A_D', '', 1),        -- T -> A_D (Término puede ser un Número/Dígito)
(FALSE, 'E', 'A_D', '', 1),        -- E -> A_D (Expresión puede ser un Número/Dígito)
(FALSE, 'F', 'A_D', '', 1),        -- F -> A_D (Factor es un Dígito)
(FALSE, 'A_D', 'D', '', 1),        -- A_D -> D (Token para Dígito)
(FALSE, 'A_MAS', '+', '', 1),      -- A_MAS -> +
(FALSE, 'A_POR', '*', '', 1),      -- A_POR -> *
(FALSE, 'A_PAR_A', '(', '', 1),    -- A_PAR_A -> (
(FALSE, 'A_PAR_C', ')', '', 1);    -- A_PAR_C -> )