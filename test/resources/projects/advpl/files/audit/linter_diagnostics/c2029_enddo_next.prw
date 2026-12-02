// Do not submit this file to the repository if any corrections are made.
// C2029: o pre-processador so emite quando o NEXT/ENDDO fecha outro bloco.
// A compilacao para no primeiro erro: o ENDDO dentro do FOR (tambem C2029) nao e alcancado.
Function C2029()
	While .T.
	Next                                     // C2029: NEXT does not match FOR
	EndDo
	For nI := 1 To 2
	EndDo                                    // C2029: ENDDO does not match WHILE
	Next
Return Nil
