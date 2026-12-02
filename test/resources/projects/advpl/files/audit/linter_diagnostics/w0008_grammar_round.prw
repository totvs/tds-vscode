// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:905 (RoundFunct).
// Esperado: W0008 "Too few parameters calling ROUND".
Function W8Round()
	Local xValue := Round()                 // W0008: advpl/advpl.ycc:905 (RoundFunct)
Return xValue
