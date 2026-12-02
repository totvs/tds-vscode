// Non-functional sources. For testing purposes only.
// Componente visual TMsgItem pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgItemOptional()
	Local oMsgBar
	Local oMsgItem

	// DEFINE MSGITEM com 3 opcionais na ordem do #xcommand: OF, PROMPT e SIZE
	DEFINE MSGITEM oMsgItem ;
		OF oMsgBar ;
		PROMPT "Item" ;
		SIZE 100

Return
