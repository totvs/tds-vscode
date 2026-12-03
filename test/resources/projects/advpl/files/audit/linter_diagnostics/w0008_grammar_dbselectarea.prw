// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:912 (DbSelectAreaFunct).
// Esperado: C2003 Syntax Error no modo padrao (a regra da gramatica exige argumentos) e W0008 "Too few parameters calling DBSELECTAREA" no tree-sitter.
Function W8Dbselectarea()
	Local xValue := Dbselectarea()                 // W0008: advpl/advpl.ycc:912 (DbSelectAreaFunct)
Return xValue
