// Do not submit this file to the repository if any corrections are made.
#include "protheus.ch"

// W0014: classe AdvPL sobrescreve metodo de classe binaria (pai TButton). O metodo deve estar
// declarado na propria classe pai (tButtonInt: New, Create, Click, setPopupMenu).
Class CW0014 From TButton
	Method Click()
EndClass

Method Click() Class CW0014                  // W0014: redefinition of language parent method TBUTTON:CLICK
Return Nil
