// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:898 (TrimFunct).
// Esperado: C2003 Syntax Error no modo padrao (a regra da gramatica exige argumentos). No tree-sitter o teste e pulado: Trim nao esta em _binary_functions.tlpp e nao ha W0008.
Function W8Trim()
	Local xValue := Trim()                 // W0008: advpl/advpl.ycc:898 (TrimFunct)
Return xValue
