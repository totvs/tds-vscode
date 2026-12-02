// Non-functional sources. For testing purposes only.
// Componente visual TComboBox pela sintaxe de comando (@ COMBOBOX, @ MSCOMBOBOX).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTComboBox()
	Local oFont
	Local oDlg
	Local oComboBox
	Local oMsComboBox
	Local cOption   := "1"
	Local cMsOption := "1"
	Local aOptions  := {"1=First", "2=Second", "3=Third"}
	Local aBitmaps  := {"BMP1", "BMP2", "BMP3"}

	// TComboBox
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> COMBOBOX [ <oCbx> VAR ] <cVar> ;
	        [ <items: ITEMS, PROMPTS> <aItems> ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ <dlg:OF,WINDOW,DIALOG> <oWnd> ] ;
	        [ <help:HELPID, HELP ID> <nHelpId> ] ;
	        [ ON CHANGE <uChange> ] ;
	        [ VALID <uValid> ] ;
	        [ <color: COLOR,COLORS> <nClrText> [,<nClrBack>] ] ;
	        [ <pixel: PIXEL> ] ;
	        [ FONT <oFont> ] ;
	        [ <update: UPDATE> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ WHEN <uWhen> ] ;
	        [ <design: DESIGN> ] ;
	        [ BITMAPS <acBitmaps> ] ;
	        [ ON DRAWITEM <uBmpSelect> ]
	*/
	@ 100, 070 COMBOBOX oComboBox VAR cOption ;
		ITEMS aOptions ;
		SIZE 060, 010 ;
		OF oDlg ;
		HELPID 5 ;
		ON CHANGE {|| .T.} ;
		VALID .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		PIXEL ;
		FONT oFont ;
		UPDATE ;
		MESSAGE "Option" ;
		WHEN .T. ;
		DESIGN ;
		BITMAPS aBitmaps ;
		ON DRAWITEM {|| .T.}

	// TComboBox (MsComboBox)
	/* sigawin.ch:
	   #xcommand @ <nRow>, <nCol> MSCOMBOBOX [ <oCbx> VAR ] <cVar> ;
	                    [ <items: ITEMS, PROMPTS> <aItems> ] ;
	                    [ SIZE <nWidth>, <nHeight> ] ;
	                    [ <dlg:OF,WINDOW,DIALOG> <oWnd> ] ;
	                    [ <help:HELPID, HELP ID> <nHelpId> ] ;
	                    [ ON CHANGE <uChange> ] ;
	                    [ VALID <uValid> ] ;
	                    [ <color: COLOR,COLORS> <nClrText> [,<nClrBack>] ] ;
	                    [ <pixel: PIXEL> ] ;
	                    [ FONT <oFont> ] ;
	                    [ <update: UPDATE> ] ;
	                    [ MESSAGE <cMsg> ] ;
	                    [ WHEN <uWhen> ] ;
	                    [ <design: DESIGN> ] ;
	                    [ BITMAPS <acBitmaps> ] ;
	                    [ ON DRAWITEM <uBmpSelect> ]
	*/
	@ 100, 140 MSCOMBOBOX oMsComboBox VAR cMsOption ;
		ITEMS aOptions ;
		SIZE 060, 010 ;
		OF oDlg ;
		HELPID 6 ;
		ON CHANGE {|| .T.} ;
		VALID .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		PIXEL ;
		FONT oFont ;
		UPDATE ;
		MESSAGE "Option" ;
		WHEN .T. ;
		DESIGN ;
		BITMAPS aBitmaps ;
		ON DRAWITEM {|| .T.}

Return
