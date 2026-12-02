// Do not submit this file to the repository if any corrections are made.
// Todos os erros (C) em um unico fonte: cada funcao forca um erro.
// Um erro pode gerar erros em cascata nas funcoes seguintes.
#include "protheus.ch"
#include "arquivo_inexistente_c2090.ch"      // C2090: file not found

#define CIRC_A CIRC_B
#define CIRC_B CIRC_A

Local nOutside := 1                          // C2006: statement outside function (Local fora de funcao)

Static &cName := 1                           // C2015: illegal initializer (macro na inicializacao)

Class CAllErrors
	Local nInClass := 1                      // C2021: invalid definition inside CLASS
	Method New()
EndClass

Class CAllErrors                             // C2022: duplicated class
	Method New()
EndClass

Method New() Class CAllErrors
Return Self

Method NotDeclared() Class CAllErrors        // C2021: missing prototype of method
Return Nil

Method Orphan() Class ClasseInexistente      // C2021: missing class definition
Return Nil

Function Len( x )                            // C2022: redefinition of language function
Return 0

Function 1Invalid()                          // C2091 (comentado no pre-processador): gera C2003
Return Nil

Function E2001( , nB )                       // C2001: missing parameter identifier
Return Nil

Function E2002()
	Local nA := (1 + 2                       // C2002: unbalanced parenthesis
	Local aB := {1, 2                        // C2002: unbalanced brackets
Return Nil

Function E2003()
	Local nA := 1
	nA := := 2                               // C2003: syntax error
Return Nil

Function E2009()
	Local nA := 1
	nA := Max(@SA1->A1_COD, 1)               // C2009: invalid use of @ (campo de alias)
Return nA

Function E2011()
	Exit                                     // C2011: EXIT with no loop
Return Nil

Function E2012()
	Loop                                     // C2012: LOOP with no loop
Return Nil

Function E2013()
	While .T.
		Begin Sequence
			Exit                             // C2013: EXIT violates SEQUENCE
		End Sequence
	EndDo
Return Nil

Function E2014()
	While .T.
		Begin Sequence
			Loop                             // C2014: LOOP violates SEQUENCE
		End Sequence
	EndDo
Return Nil

Function E2021a()
	::NaoExiste()                            // C2021: unsupported call to ::
Return Nil

Function E2024()
	If .T.                                   // C2024: unclosed control structure
		ConOut('a')
Return Nil

Function E2025()
	Else                                     // C2025: ELSE does not match IF
Return Nil

Function E2026()
	ElseIf .T.                               // C2026: ELSEIF does not match IF
Return Nil

Function E2027()
	While .T.
	EndIf                                    // C2027: ENDIF does not match IF
	EndDo
Return Nil

Function E2029a()
	Local nI
	For nI := 1 To 2
	EndDo                                    // C2029: ENDDO does not match WHILE
	Next
Return Nil

Function E2029b()
	While .T.
	Next                                     // C2029: NEXT does not match FOR
	EndDo
Return Nil

Function E2030()
	While .T.
	EndCase                                  // C2030: ENDCASE does not match CASE
	EndDo
Return Nil

Function E2032()
	While .T.
	End Sequence                             // C2032: END SEQUENCE does not match
	EndDo
Return Nil

Function E2033()
	End Try                                  // C2033: END TRY does not match TRY
Return Nil

Function E2051()
	ConOut('a')
	Local nA := 1                            // C2051: LOCAL after executable statement
Return nA

Function E2078()
	Local nA := CIRC_A                       // C2078: circular #define
Return nA

Function E2086()
	Begin Sequence
		Return Nil                           // C2086: RETURN violates SEQUENCE
	End Sequence
Return Nil

Function E3033()	Local nA := ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))          // C3033: expression too complex
Return nA

Function E0004()
	For nI := 1 To 10                        // C0004: for variable is not Local
	Next
Return Nil

#else                                        // C2070: #else does not match #ifdef

#ifdef TOTVS                                 // C2068: #ifdef without #endif
Function E2068()
Return Nil
