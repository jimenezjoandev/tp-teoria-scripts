TRUNCATE cyk_parser.GLC_en_FNC;

INSERT INTO cyk_parser.GLC_en_FNC 
(start, parte_izq, parte_der1, parte_der2, tipo_produccion)
VALUES
(TRUE,  'S', 'T_L', 'X1', 2),
(TRUE,  'S', 'T_L', 'T_R', 2),
(FALSE, 'X1', 'PARES', 'T_R', 2),
(FALSE, 'PARES', 'PAR', 'X2', 2),
(FALSE, 'X2', 'T_K', 'PARES', 2),
(FALSE, 'PARES', 'T_S', 'X3', 2),
(FALSE, 'PAR', 'T_S', 'X3', 2),
(FALSE, 'X3', 'T_C', 'VAL', 2),
(FALSE, 'VAL', 'T_L', 'X1', 2),
(FALSE, 'VAL', 'T_L', 'T_R', 2),
(FALSE, 'VAL', 's', '', 1),
(FALSE, 'VAL', 'n', '', 1),
(FALSE, 'T_L', '{', '', 1),
(FALSE, 'T_R', '}', '', 1),
(FALSE, 'T_C', ':', '', 1),
(FALSE, 'T_K', ',', '', 1),
(FALSE, 'T_S', 's', '', 1),
(FALSE, 'T_N', 'n', '', 1);