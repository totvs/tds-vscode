// Non-functional sources. For testing purposes only.
// Componente visual TMsgBar pela sintaxe de comando (DEFINE MESSAGE BAR).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgBar()
	Local oFont
	Local oDlg
	Local oMsgBar

	// TMsgBar / TMsgItem
	/* protheus.ch:
	   #xcommand DEFINE MESSAGE [ BAR ] [<oMsg>] ;
	        [ OF <oWnd> ] ;
	        [ PROMPT <cMsg> ] ;
	        [ <center: CENTER, CENTERED> ] ;
	        [ <clock: CLOCK, TIME> ] ;
	        [ <date: DATE> ] ;
	        [ <kbd: KEYBOARD> ] ;
	        [ FONT <oFont> ] ;
	        [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack> ] ] ;
	        [ <inset: NO INSET, NOINSET> ]
	*/
	DEFINE MESSAGE BAR oMsgBar ;
		OF oDlg ;
		PROMPT "Ready" ;
		CENTER ;
		CLOCK ;
		DATE ;
		KEYBOARD ;
		FONT oFont ;
		COLOR CLR_BLACK, CLR_WHITE ;
		NOINSET

Return
