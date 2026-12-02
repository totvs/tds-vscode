// Non-functional sources. For testing purposes only.
// Componente visual MsGet pela sintaxe de comando (@ MSGET).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMsGet()
	Local oFont
	Local oCursor
	Local oDlg
	Local oMsGet
	Local cName     := Space(40)

	// MsGet
	/* sigawin.ch:
	   #command @ <nRow>, <nCol> MSGET [ <oGet> VAR ] <uVar> ;
	                   [ <dlg: OF, WINDOW, DIALOG> <oWnd> ] ;
	                   [ PICTURE <cPict> ] ;
	                   [ VALID <ValidFunc> ] ;
	                   [ <color:COLOR,COLORS> <nClrFore> [,<nClrBack>] ] ;
	                   [ SIZE <nWidth>, <nHeight> ]    ;
	                   [ FONT <oFont> ] ;
	                   [ <design: DESIGN> ] ;
	                   [ CURSOR <oCursor> ] ;
	                   [ <pixel: PIXEL> ] ;
	                   [ MESSAGE <cMsg> ] ;
	                   [ <update: UPDATE> ] ;
	                   [ WHEN <uWhen> ] ;
	                   [ <lCenter: CENTER, CENTERED> ] ;
	                   [ <lRight: RIGHT> ] ;
	                   [ ON CHANGE <uChange> ] ;
	                   [ <readonly: READONLY, NO MODIFY> ] ;
	                   [ <pass: PASSWORD> ] ;
	                   [ F3 <cAlias> ];
	                   [ <lNoBorder: NO BORDER, NOBORDER> ] ;
	                   [ <help:HELPID, HELP ID> <nHelpId> ] ;
	                   [ <lHasButton: HASBUTTON> ]
	*/
	@ 005, 070 MSGET oMsGet VAR cName ;
		OF oDlg ;
		PICTURE "@!" ;
		VALID !Empty(cName) ;
		COLOR CLR_BLACK, CLR_WHITE ;
		SIZE 100, 010 ;
		FONT oFont ;
		DESIGN ;
		CURSOR oCursor ;
		PIXEL ;
		MESSAGE "Name" ;
		UPDATE ;
		WHEN .T. ;
		CENTER ;
		RIGHT ;
		ON CHANGE {|| .T.} ;
		READONLY ;
		PASSWORD ;
		F3 "SA1" ;
		NO BORDER ;
		HELPID 1 ;
		HASBUTTON

Return
