// Non-functional sources. For testing purposes only.
// Componente visual TRadMenu pela sintaxe de comando (@ RADIO).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTRadMenu()
	Local oDlg
	Local oRadio
	Local nRadio    := 1

	// TRadMenu
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> RADIO [ <oRadMenu> VAR ] <nVar> ;
	        [ <prm: PROMPT, ITEMS> <cItems,...> ] ;
	        [ <of: OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ <help:HELPID, HELP ID> <nHelpId,...> ] ;
	        [ <change: ON CLICK, ON CHANGE> <uChange> ] ;
	        [ COLOR <nClrFore> [,<nClrBack>] ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <uWhen> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ VALID <uValid> ] ;
	        [ <lDesign: DESIGN> ] ;
	        [ <lLook3d: 3D> ] ;
	        [ <lPixel: PIXEL> ]
	*/
	@ 180, 005 RADIO oRadio VAR nRadio ;
		ITEMS "Option 1", "Option 2", "Option 3" ;
		OF oDlg ;
		HELPID 7, 8, 9 ;
		ON CHANGE {|| .T.} ;
		COLOR CLR_BLACK, CLR_WHITE ;
		MESSAGE "Radio" ;
		UPDATE ;
		WHEN .T. ;
		SIZE 060, 030 ;
		VALID .T. ;
		DESIGN ;
		3D ;
		PIXEL

Return
