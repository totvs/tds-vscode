// Non-functional sources. For testing purposes only.
// Componente visual TTimer pela sintaxe de comando (DEFINE TIMER, ACTIVATE TIMER).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTTimer()
	Local oDlg
	Local oMeter
	Local oTimer
	Local nMeter    := 0

	// TTimer
	/* protheus.ch:
	   #xcommand DEFINE TIMER [ <oTimer> ] ;
	        [ INTERVAL <nInterval> ] ;
	        [ ACTION <uAction,...> ] ;
	        [ <of: OF, WINDOW, DIALOG> <oWnd> ]
	*/
	DEFINE TIMER oTimer ;
		INTERVAL 1000 ;
		ACTION (nMeter++, oMeter:Set(nMeter)) ;
		OF oDlg

	/* protheus.ch:
	   #xcommand ACTIVATE TIMER <oTimer>
	*/
	ACTIVATE TIMER oTimer

Return
