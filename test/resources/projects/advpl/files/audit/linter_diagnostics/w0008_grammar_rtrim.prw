// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:899 (RTrimFunct).
// Esperado: W0008 "Too few parameters calling RTRIM".
Function W8Rtrim()
	Local xValue := Rtrim()                 // W0008: advpl/advpl.ycc:899 (RTrimFunct)
Return xValue
