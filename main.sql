SELECT cyk_parser.cyk('{"a":"hola"}'); -- V
SELECT cyk_parser.cyk('{"a":"hola", "f": {}}'); -- V
SELECT cyk_parser.cyk('{"a":"hola", "f":{4}}'); -- F