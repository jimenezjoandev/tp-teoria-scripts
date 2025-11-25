TRUNCATE cyk_parser.GLC_en_FNC;

INSERT INTO cyk_parser.GLC_en_FNC 
(start, parte_izq, parte_der1, parte_der2, tipo_produccion)
VALUES
(TRUE,  'E', 'E', 'X1', 2),
(FALSE, 'X1', 'A_MAS', 'T', 2),
(FALSE, 'T', 'T', 'X2', 2),
(FALSE, 'X2', 'A_POR', 'F', 2),
(FALSE, 'F', 'A_PAR_A', 'X3', 2),
(FALSE, 'X3', 'E', 'A_PAR_C', 2),
(FALSE, 'E', 'F', '', 1),
(FALSE, 'T', 'A_D', '', 1),
(FALSE, 'E', 'A_D', '', 1),
(FALSE, 'F', 'A_D', '', 1),
(FALSE, 'A_D', 'D', '', 1),
(FALSE, 'A_MAS', '+', '', 1),
(FALSE, 'A_POR', '*', '', 1),
(FALSE, 'A_PAR_A', '(', '', 1),
(FALSE, 'A_PAR_C', ')', '', 1);