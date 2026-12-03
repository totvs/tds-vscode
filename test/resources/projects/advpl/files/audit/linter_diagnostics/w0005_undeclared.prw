// Do not submit this file to the repository if any corrections are made.
// W0005 esta comentado em AYaccClass::compilerWarning (advpl/advyacc.cpp): nao e emitido; o LS (tree-sitter)
// nao tem verificacao equivalente. O teste e pulado nos dois modos.
Function W0005()
	nUndeclared := 5                         // W0005: undeclared variable
Return nUndeclared
