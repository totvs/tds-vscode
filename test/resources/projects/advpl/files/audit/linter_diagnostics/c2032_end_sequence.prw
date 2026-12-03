// Do not submit this file to the repository if any corrections are made.
// C2032: END SEQUENCE fechando outro bloco (aqui, WHILE). No modo padrao o compilador publica C2003 (linha do
// ENDDO); no tree-sitter o LS emite C2032 (WorkspaceFile::checkEndSequence). Ver testC2032EndSequence.
Function C2032()
	While .T.
	End Sequence                             // C2032: END SEQUENCE does not match BEGIN SEQUENCE
	EndDo
Return Nil
