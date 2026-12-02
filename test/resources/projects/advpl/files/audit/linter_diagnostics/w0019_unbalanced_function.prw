// Do not submit this file to the repository if any corrections are made.
Function W0019()
	Local local := 1                         // W0019: statement unbalanced function in LOCAL
	ConOut(local)
	                                         // W0019: funcao sem Return antes da proxima funcao

Function W0019Next()
Return Nil
