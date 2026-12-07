// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:906 (ValFunct).
// Esperado: C2003 Syntax Error no modo padrao (a regra da gramatica exige argumentos) e W0008 "Too few parameters calling VAL" no tree-sitter.
Function W8Val()
	Local xValue := Val()                 // W0008: advpl/advpl.ycc:906 (ValFunct)
Return xValue
