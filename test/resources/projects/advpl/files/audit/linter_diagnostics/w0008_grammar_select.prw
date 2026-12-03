// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:883 (FunctionCallSelect).
// Sem diagnostico nos dois modos (teste pulado): no padrao Select() vira chamada comum (IdentSelect; Select aceita zero parametros); no tree-sitter o parametro [calias] de _binary_functions.tlpp e opcional.
Function W8Select()
	Local xValue := Select()                 // W0008: advpl/advpl.ycc:883 (FunctionCallSelect)
Return xValue
