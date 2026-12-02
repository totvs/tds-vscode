// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:900 (LTrimFunct).
// Esperado: W0008 "Too few parameters calling LTRIM".
Function W8Ltrim()
	Local xValue := Ltrim()                 // W0008: advpl/advpl.ycc:900 (LTrimFunct)
Return xValue
