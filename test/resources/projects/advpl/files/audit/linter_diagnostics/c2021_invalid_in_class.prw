// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// C2021: o compilador so emite "Invalid definition inside CLASS...ENDCLASS definition" quando uma
// Function/Procedure (AYaccClass::newFunction) ou outra Class e definida com a classe ainda aberta
// (sem ENDCLASS). "Local" dentro da classe gera C2006 (comando fora de funcao).
Class C2021d
	Method New()
Function C2021dFunction()                    // C2021: Invalid definition inside CLASS...ENDCLASS
Return Nil
