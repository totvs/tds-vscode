// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:895 (SubStrFunct).
// Esperado: W0008 "Too few parameters calling SUBSTR".
Function W8Substr()
	Local xValue := Substr()                 // W0008: advpl/advpl.ycc:895 (SubStrFunct)
Return xValue
