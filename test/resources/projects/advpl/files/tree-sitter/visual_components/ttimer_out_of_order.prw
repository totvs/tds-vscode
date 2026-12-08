// Non-functional sources. For testing purposes only.
// Componente visual TTimer pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTimerOutOfOrder()
	Local oDlg
	Local oTimer

	// DEFINE TIMER: OF, ACTION e INTERVAL (inverso do #xcommand)
	DEFINE TIMER oTimer ;
		OF oDlg ;
		ACTION MsgInfo("Timer", "Info") ;
		INTERVAL 1000

	ACTIVATE TIMER oTimer

Return
