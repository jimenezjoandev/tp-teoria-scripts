WITH MatrizCalculada AS (
    SELECT 
        i,
        i + j - 1 AS j_fin, 
        j AS longitud,
        ARRAY_TO_STRING(x::TEXT[], ',') AS variables
    FROM 
        cyk_parser.matriz_cyk
)
SELECT 
    t.longitud AS "NIVEL",
    STRING_AGG(
        'X[' || t.i || ',' || t.j_fin || ']: {' || t.variables || '}' , 
        ' | ' 
        ORDER BY t.i 
    ) AS "CELDAS_Xij"
FROM 
    MatrizCalculada t
WHERE
    t.variables IS NOT NULL AND t.longitud > 0
GROUP BY t.longitud
ORDER BY t.longitud ASC;