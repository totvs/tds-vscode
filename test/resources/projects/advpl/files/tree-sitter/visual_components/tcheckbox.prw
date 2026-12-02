// Non-functional sources. For testing purposes only.
// Componente visual TCheckBox pela sintaxe de comando (@ CHECKBOX).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTCheckBox()
	Local oFont
	Local oDlg
	Local oCheckBox
	Local lActive   := .T.

	// TCheckBox
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> CHECKBOX [ <oCbx> VAR ] <lVar> ;
	        [ PROMPT <cCaption> ] ;
	        [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <help:HELPID, HELP ID> <nHelpId> ] ;
	        [ FONT <oFont> ] ;
	        [ <change: ON CLICK, ON CHANGE> <uClick> ] ;
	        [ VALID   <ValidFunc> ] ;
	        [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ] ;
	        [ <design: DESIGN> ] ;
	        [ <pixel: PIXEL> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <WhenFunc> ]
	*/
	@ 100, 005 CHECKBOX oCheckBox VAR lActive ;
		PROMPT "Active" ;
		OF oDlg ;
		SIZE 060, 010 ;
		HELPID 4 ;
		FONT oFont ;
		ON CLICK {|| .T.} ;
		VALID .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		DESIGN ;
		PIXEL ;
		MESSAGE "Active" ;
		UPDATE ;
		WHEN .T.

Return
