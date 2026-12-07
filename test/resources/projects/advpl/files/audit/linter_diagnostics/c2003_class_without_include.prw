// Do not submit this file to the repository if any corrections are made.
// C2003: definicao de classe sem #include "protheus.ch". CLASS, METHOD e ENDCLASS sao #xcommand de
// protheus.ch (msobject.ch); sem o include, "Class ClassWithoutInclude" e lido como dois
// identificadores seguidos e o compilador publica Syntax Error na linha do CLASS.
Class ClassWithoutInclude                    // C2003: Syntax Error
	Data cName
	Method New()
EndClass

Method New() Class ClassWithoutInclude
	::cName := "x"
Return Self
