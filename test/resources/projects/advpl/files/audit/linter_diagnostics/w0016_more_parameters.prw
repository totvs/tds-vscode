// Do not submit this file to the repository if any corrections are made.
Function W0016()
	TwoParams(1, 2, 3)                       // W0016: more parameters used in function call than expected
Return Nil

Static Function TwoParams(nA, nB)
Return nA + nB
