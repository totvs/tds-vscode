// Do not submit this file to the repository if any corrections are made.
// Chamada sem parametros a funcao definida pela gramatica: advpl/advpl.ycc:912 (DbSelectAreaFunct).
// Esperado: W0008 "Too few parameters calling DBSELECTAREA".
Function W8Dbselectarea()
	Local xValue := Dbselectarea()                 // W0008: advpl/advpl.ycc:912 (DbSelectAreaFunct)
Return xValue
