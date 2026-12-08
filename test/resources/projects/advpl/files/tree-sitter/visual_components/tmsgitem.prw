// Non-functional sources. For testing purposes only.
// Componente visual TMsgItem pela sintaxe de comando (DEFINE MSGITEM).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsgItem()
	Local oFont
	Local oMsgBar
	Local oMsgItem

	/* protheus.ch:
	   #xcommand DEFINE MSGITEM [<oMsgItem>] ;
	        [ OF <oMsgBar> ] ;
	        [ PROMPT <cMsg> ] ;
	        [ SIZE <nSize> ] ;
	        [ FONT <oFont> ] ;
	        [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack> ] ] ;
	        [ ACTION <uAction> ]
	*/
	DEFINE MSGITEM oMsgItem ;
		OF oMsgBar ;
		PROMPT "Item" ;
		SIZE 100 ;
		FONT oFont ;
		COLOR CLR_BLACK, CLR_WHITE ;
		ACTION MsgInfo("Item", "Info")

Return
