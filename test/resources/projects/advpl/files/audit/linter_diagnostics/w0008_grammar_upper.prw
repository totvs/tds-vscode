// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:902 (UpperFunct).
// Esperado: W0008 "Too few parameters calling UPPER" no tree-sitter. No modo padrao Upper() casa com a regra UpperFunctNull (upper '(' ')') e nao gera diagnostico.
Function W8Upper()
	Local xValue := Upper()                 // W0008: advpl/advpl.ycc:902 (UpperFunct)
Return xValue
