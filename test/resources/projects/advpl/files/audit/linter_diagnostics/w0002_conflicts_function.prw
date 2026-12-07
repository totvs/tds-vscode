// Do not submit this file to the repository if any corrections are made.
// W0002 esta comentado em AYaccClass::compilerWarning (advpl/advyacc.cpp): nao e emitido; o LS (tree-sitter)
// nao tem verificacao equivalente. O teste e pulado nos dois modos.
Function W0002()
	Local Len := 1                           // W0002: variable name conflicts with a function name
Return Len
