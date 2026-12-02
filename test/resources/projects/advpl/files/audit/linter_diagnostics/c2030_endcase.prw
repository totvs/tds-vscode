// Do not submit this file to the repository if any corrections are made.
// C2030: o pre-processador so emite quando o ENDCASE fecha outro bloco (aqui, WHILE).
Function C2030()
	While .T.
	EndCase                                  // C2030: ENDCASE does not match CASE
	EndDo
Return Nil
