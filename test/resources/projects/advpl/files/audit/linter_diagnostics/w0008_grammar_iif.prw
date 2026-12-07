// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:1064 (IifCmd1).
// Esperado: C2003 Syntax Error no modo padrao (a regra da gramatica exige argumentos) e W0008 "Too few parameters calling IIF" no tree-sitter.
Function W8Iif()
	Local xValue := Iif()                 // W0008: advpl/advpl.ycc:1064 (IifCmd1)
Return xValue
