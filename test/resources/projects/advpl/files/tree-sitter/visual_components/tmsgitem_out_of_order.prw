// Non-functional sources. For testing purposes only.
// Componente visual TMsgItem pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgItemOutOfOrder()
	Local oMsgBar
	Local oMsgItem

	// DEFINE MSGITEM: ACTION, SIZE, PROMPT e OF (inverso do #xcommand)
	DEFINE MSGITEM oMsgItem ;
		ACTION MsgInfo("Item", "Info") ;
		SIZE 100 ;
		PROMPT "Item" ;
		OF oMsgBar

Return
