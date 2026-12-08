// Non-functional sources. For testing purposes only.
// Componente visual TGet pela sintaxe de comando (@ GET).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTGet()
	Local oFont
	Local oCursor
	Local oDlg
	Local oGet
	Local cPassword := Space(20)

	// TGet
	/* protheus.ch:
	   #command @ <nRow>, <nCol> GET [ <oGet> VAR ] <uVar> ;
	       [ <dlg: OF, WINDOW, DIALOG> <oWnd> ] ;
	       [ PICTURE <cPict> ] ;
	       [ VALID <ValidFunc> ] ;
	       [ <color:COLOR,COLORS> <nClrFore> [,<nClrBack>] ] ;
	       [ SIZE <nWidth>, <nHeight> ]  ;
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
	       [ <lNoBorder: NO BORDER, NOBORDER> ] ;
	       [ <help:HELPID, HELP ID> <nHelpId> ]
	*/
	@ 020, 005 GET oGet VAR cPassword ;
		OF oDlg ;
		PICTURE "@!" ;
		VALID .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		SIZE 100, 010 ;
		FONT oFont ;
		DESIGN ;
		CURSOR oCursor ;
		PIXEL ;
		MESSAGE "Password" ;
		UPDATE ;
		WHEN .T. ;
		CENTER ;
		RIGHT ;
		ON CHANGE {|| .T.} ;
		READONLY ;
		PASSWORD ;
		NO BORDER ;
		HELPID 2

Return
