// Non-functional sources. For testing purposes only.
// Componente visual TMultiGet pela sintaxe de comando (@ GET MULTILINE).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMultiGet()
	Local oFont
	Local oCursor
	Local oDlg
	Local oMultiGet
	Local cMemo     := ""

	// TMultiGet
	/* protheus.ch:
	   #command @ <nRow>, <nCol> GET [ <oGet> VAR ] <uVar> ;
	       [ <dlg: OF, WINDOW, DIALOG> <oWnd> ] ;
	       [ <memo: MULTILINE, MEMO, TEXT> ] ;
	       [ <color:COLOR,COLORS> <nClrFore> [,<nClrBack>] ] ;
	       [ SIZE <nWidth>, <nHeight> ] ;
	       [ FONT <oFont> ] ;
	       [ <hscroll: HSCROLL> ] ;
	       [ CURSOR <oCursor> ] ;
	       [ <pixel: PIXEL> ] ;
	       [ MESSAGE <cMsg> ] ;
	       [ <update: UPDATE> ] ;
	       [ WHEN <uWhen> ] ;
	       [ <lCenter: CENTER, CENTERED> ] ;
	       [ <lRight: RIGHT> ] ;
	       [ <readonly: READONLY, NO MODIFY> ] ;
	       [ VALID <uValid> ] ;
	       [ ON CHANGE <uChange> ] ;
	       [ <lDesign: DESIGN> ] ;
	       [ <lNoBorder: NO BORDER, NOBORDER> ] ;
	       [ <lNoVScroll: NO VSCROLL> ]
	*/
	@ 035, 005 GET oMultiGet VAR cMemo ;
		OF oDlg ;
		MULTILINE ;
		COLOR CLR_BLACK, CLR_WHITE ;
		SIZE 200, 040 ;
		FONT oFont ;
		HSCROLL ;
		CURSOR oCursor ;
		PIXEL ;
		MESSAGE "Memo" ;
		UPDATE ;
		WHEN .T. ;
		CENTER ;
		RIGHT ;
		READONLY ;
		VALID .T. ;
		ON CHANGE {|| .T.} ;
		DESIGN ;
		NO BORDER ;
		NO VSCROLL

Return
