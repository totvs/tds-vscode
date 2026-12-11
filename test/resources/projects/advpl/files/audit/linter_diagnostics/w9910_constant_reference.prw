// Do not submit this file to the repository if any corrections are made.
Function W9910()

	ByRefParam(@"text")                      // W9910: invalid constant argument as reference ( @<const> )
	__CopyFile("a.txt", "b.txt")             // W9910: Copyfile is for internal use only
Return Nil

Static Function ByRefParam(cValue)
Return cValue
