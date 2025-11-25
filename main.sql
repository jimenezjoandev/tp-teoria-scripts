SELECT cyk_parser.cyk('{"a":"hola"}'); -- V
SELECT cyk_parser.cyk('{"a":"hola", "f": {}}'); -- V
SELECT cyk_parser.cyk('{"a":"hola", "f":{4}}'); -- F

SELECT cyk_parser.cyk('1+2'); -- V
SELECT cyk_parser.cyk('1f2'); -- F