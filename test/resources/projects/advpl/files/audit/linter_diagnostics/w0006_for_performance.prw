// Do not submit this file to the repository if any corrections are made.
// W0006 esta comentado em AYaccClass::compilerWarning (advpl/advyacc.cpp): nao e emitido.
Function W0006()
	Local nI
	Local aList := {1, 2, 3}
	For nI := 1 To Len(aList)                // W0006: check FOR...TO for performance issue
	Next
Return Nil
