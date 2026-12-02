// Do not submit this file to the repository if any corrections are made.
// C2032: o pre-processador so emite quando o END SEQUENCE fecha outro bloco (aqui, WHILE).
Function C2032()
	While .T.
	End Sequence                             // C2032: END SEQUENCE does not match BEGIN SEQUENCE
	EndDo
Return Nil
