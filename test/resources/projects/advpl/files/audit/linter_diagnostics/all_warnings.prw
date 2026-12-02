// Do not submit this file to the repository if any corrections are made.
// Todos os avisos (W) em um unico fonte: cada funcao forca um aviso.
// W0002, W0005, W0006 e W0010 estao comentados em advpl/advyacc.cpp e nao sao emitidos.
#include "protheus.ch"

Static nStaticUnused := 0                    // W0009: static variable never used

// W0014: classe AdvPL sobrescreve metodo de classe binaria (pai TButton). O metodo deve estar
// declarado na propria classe pai (tButtonInt: New, Create, Click, setPopupMenu).
Class CAllWarnings From TButton
	Method Click()
EndClass

Method Click() Class CAllWarnings            // W0014: redefinition of language parent method TBUTTON:CLICK
Return Nil

Function W0001()
	Local nA := 1, nB := 2
	nA + nB                                  // W0001: command has no effect
Return nA + nB

//Emite sintax error
Function W0002()
	//Local Len := 1                           // W0002: variable name conflicts with a function name
Return xLen

Function W0003()
	Local nUnused := 1                       // W0003: local variable never used
Return Nil

//Emite erro C0004: for variable is not Local
Function W0004()
	//For nI := 1 To 10                        // W0004: for variable is not Local (codigo 4 nos dois modos)
	//Next
Return Nil

Function W0005()
	nUndeclared := 5                         // W0005: undeclared variable
Return nUndeclared

Function W0006()
	Local nI
	Local aList := {1, 2, 3}
	For nI := 1 To Len(aList)                // W0006: check FOR...TO for performance issue
	Next
Return Nil

Function W0007()
	Local cText := DToS(Date(), 1)           // W0007: too many parameters calling DTOS
Return cText

Function W0008()
	Local cText := DToS()                    // W0008: too few parameters calling DTOS
Return cText

Static Function NeverCalled()                // W0010: static function never called
Return Nil

Function W0011()
	Local nDup := 1
	Local nDup := 2                          // W0011: variable redefined
Return nDup

Function W0012()
	Local lValue := NToL(1)                  // W0012: function NTOL is deprecated
Return lValue

Function W0015()
	Local nValue as numeric
	nValue := "text"                         // W0015: incompatible types between N and C
Return nValue

Function W0016()
	TwoParams(1, 2, 3)                       // W0016: more parameters used in function call than expected
Return Nil

Static Function TwoParams(nA, nB)
Return nA + nB

Function W0017()
	TypedParam("text")                       // W0017: argument #1 error, expected N found C
Return Nil

Static Function TypedParam(nValue as numeric)
Return nValue

Function W0018()
	GetValue() := 3                          // W0018: unsupported assign to function call
Return Nil

Static Function GetValue()
Return 1

Function W9910()
	ByRefParam(@"text")                      // W9910: invalid constant argument as reference ( @<const> )
	__CopyFile("a.txt", "b.txt")             // W9910: Copyfile is for internal use only
Return Nil

Static Function ByRefParam(cValue)
Return cValue

Function W0019()
	Local local := 1                         // W0019: statement unbalanced function in LOCAL
	ConOut(local)
	                                         // W0019: funcao sem Return antes da proxima funcao

Function W0019Next()
Return Nil
