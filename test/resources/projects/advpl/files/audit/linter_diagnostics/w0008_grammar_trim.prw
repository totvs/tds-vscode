// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:898 (TrimFunct).
// Esperado: W0008 "Too few parameters calling TRIM".
Function W8Trim()
	Local xValue := Trim()                 // W0008: advpl/advpl.ycc:898 (TrimFunct)
Return xValue
