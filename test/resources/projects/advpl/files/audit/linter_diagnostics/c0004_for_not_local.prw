// Do not submit this file to the repository if any corrections are made.
// C0004: o compilador publica "For variable is not Local" como erro (codigo C0004), assim como o
// Linter(=LS=) no modo tree-sitter.
Function C0004()
	For nI := 1 To 10                        // C0004: for variable is not Local (erro nos dois modos)
	Next
Return Nil
