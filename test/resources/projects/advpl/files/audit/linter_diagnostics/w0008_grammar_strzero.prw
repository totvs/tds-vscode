// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:908 (StrZeroFunct).
// Esperado: W0008 "Too few parameters calling STRZERO".
Function W8Strzero()
	Local xValue := Strzero()                 // W0008: advpl/advpl.ycc:908 (StrZeroFunct)
Return xValue
