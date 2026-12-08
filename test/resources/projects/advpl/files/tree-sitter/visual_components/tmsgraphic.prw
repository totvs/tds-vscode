// Non-functional sources. For testing purposes only.
// Componente visual TMsGraphic pela sintaxe de comando (@ MSGRAPHIC).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMsGraphic()
	Local oFont
	Local oDlg
	Local oGraphic

	// TMsGraphic
	/* msgraphi.ch:
	   #xcommand @ <nRow>, <nCol> MSGRAPHIC [<oMSGraphic>] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ FONT <oFont> ] ;
	         [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ]
	*/
	@ 390, 160 MSGRAPHIC oGraphic ;
		SIZE 150, 080 ;
		FONT oFont ;
		OF oDlg ;
		COLOR CLR_BLACK, CLR_WHITE

Return
