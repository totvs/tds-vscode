// Non-functional sources. For testing purposes only.
// Componente visual TMsgBar pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgBarOptional()
	Local oDlg
	Local oMsgBar

	// DEFINE MESSAGE BAR com 3 opcionais na ordem do #xcommand: OF, PROMPT e CENTER
	DEFINE MESSAGE BAR oMsgBar ;
		OF oDlg ;
		PROMPT "Ready" ;
		CENTER

Return
