// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:908 (StrZeroFunct).
// Esperado: C2003 Syntax Error no modo padrao (a regra da gramatica exige argumentos) e W0008 "Too few parameters calling STRZERO" no tree-sitter.
Function W8Strzero()
	Local xValue := Strzero()                 // W0008: advpl/advpl.ycc:908 (StrZeroFunct)
Return xValue

