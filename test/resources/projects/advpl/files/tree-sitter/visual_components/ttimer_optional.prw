// Non-functional sources. For testing purposes only.
// Componente visual TTimer pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTimerOptional()
	Local oDlg
	Local oTimer

	// DEFINE TIMER com 3 opcionais na ordem do #xcommand: INTERVAL, ACTION e OF
	DEFINE TIMER oTimer ;
		INTERVAL 1000 ;
		ACTION MsgInfo("Timer", "Info") ;
		OF oDlg

	ACTIVATE TIMER oTimer

Return
