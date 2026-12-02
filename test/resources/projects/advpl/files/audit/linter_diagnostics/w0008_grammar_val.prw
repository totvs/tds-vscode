// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:906 (ValFunct).
// Esperado: W0008 "Too few parameters calling VAL".
Function W8Val()
	Local xValue := Val()                 // W0008: advpl/advpl.ycc:906 (ValFunct)
Return xValue
