// Do not submit this file to the repository if any corrections are made.
// C2027: o pre-processador so emite quando o ENDIF fecha outro bloco (aqui, WHILE).
Function C2027()
	While .T.
	EndIf                                    // C2027: ENDIF does not match IF
	EndDo
Return Nil
