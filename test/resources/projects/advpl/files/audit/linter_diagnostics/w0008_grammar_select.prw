// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:883 (FunctionCallSelect).
// Esperado: W0008 "Too few parameters calling SELECT".
Function W8Select()
	Local xValue := Select()                 // W0008: advpl/advpl.ycc:883 (FunctionCallSelect)
Return xValue
