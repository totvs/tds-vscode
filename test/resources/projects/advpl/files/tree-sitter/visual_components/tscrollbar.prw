// Non-functional sources. For testing purposes only.
// Componente visual TScrollBar pela sintaxe de comando (@ SCROLLBAR).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBar()
	Local oDlg
	Local oScrollBar

	// TScrollBar
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> SCROLLBAR [ <oSbr> ] ;
	        [ <h: HORIZONTAL> ] ;
	        [ <v: VERTICAL> ] ;
	        [ RANGE <nMin>, <nMax> ] ;
	        [ PAGESTEP <nPgStep> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <up:UP, ON UP> <uUpAction> ] ;
	        [ <dn:DOWN, ON DOWN> <uDownAction> ] ;
	        [ <pgup:PAGEUP, ON PAGEUP> <uPgUpAction> ] ;
	        [ <pgdn:PAGEDOWN, ON PAGEDOWN> <uPgDownAction> ] ;
	        [ <pos: ON THUMBPOS> <uPos> ] ;
	        [ <pixel: PIXEL> ] ;
	        [ <color: COLOR,COLORS> <nClrText> [,<nClrBack>] ] ;
	        [ OF <oWnd> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <uWhen> ] ;
	        [ VALID <uValid> ] ;
	        [ <lDesign: DESIGN> ]
	*/
	@ 260, 010 SCROLLBAR oScrollBar ;
		HORIZONTAL ;
		RANGE 0, 100 ;
		PAGESTEP 10 ;
		SIZE 180, 010 ;
		UP {|| .T.} ;
		DOWN {|| .T.} ;
		PAGEUP {|| .T.} ;
		PAGEDOWN {|| .T.} ;
		ON THUMBPOS {|| .T.} ;
		PIXEL ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oDlg ;
		MESSAGE "Scroll" ;
		UPDATE ;
		WHEN .T. ;
		VALID .T. ;
		DESIGN

Return
