// Non-functional sources. For testing purposes only.
// Componente visual TMsgBar pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgBarOutOfOrder()
	Local oDlg
	Local oFont
	Local oMsgBar

	// DEFINE MESSAGE BAR: NOINSET, FONT, PROMPT e OF (inverso do #xcommand)
	DEFINE MESSAGE BAR oMsgBar ;
		NOINSET ;
		FONT oFont ;
		PROMPT "Ready" ;
		OF oDlg

Return
