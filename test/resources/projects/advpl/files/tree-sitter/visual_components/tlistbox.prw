// Non-functional sources. For testing purposes only.
// Componente visual TListBox pela sintaxe de comando (@ LISTBOX ITEMS).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTListBox()
	Local oFont
	Local oDlg
	Local oListBox
	Local nItem     := 1
	Local aOptions  := {"1=First", "2=Second", "3=Third"}
	Local aBitmaps  := {"BMP1", "BMP2", "BMP3"}

	// TListBox
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> LISTBOX [ <oLbx> VAR ] <cnVar> ;
	        [ <items: ITEMS, PROMPTS> <aList>  ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ ON CHANGE <uChange> ] ;
	        [ ON [ LEFT ] DBLCLICK <uLDblClick> ] ;
	        [ <of: OF, WINDOW, DIALOG > <oWnd> ] ;
	        [ VALID <uValid> ] ;
	        [ <color: COLOR,COLORS> <nClrFore> [,<nClrBack>] ] ;
	        [ <pixel: PIXEL> ] ;
	        [ <design: DESIGN> ] ;
	        [ FONT <oFont> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <uWhen> ] ;
	        [ BITMAPS <aBitmaps> ] ;
	        [ ON DRAWITEM <uBmpSelect> ] ;
	        [ <multi: MULTI, MULTIPLE, MULTISEL> ] ;
	        [ <sort: SORT> ] ;
	        [ ON RIGHT CLICK <uRClick> ]
	*/
	@ 115, 005 LISTBOX oListBox VAR nItem ;
		ITEMS aOptions ;
		SIZE 060, 040 ;
		ON CHANGE {|| .T.} ;
		ON DBLCLICK {|| .T.} ;
		OF oDlg ;
		VALID .T. ;
		COLOR CLR_BLACK, CLR_WHITE ;
		PIXEL ;
		DESIGN ;
		FONT oFont ;
		MESSAGE "Items" ;
		UPDATE ;
		WHEN .T. ;
		BITMAPS aBitmaps ;
		ON DRAWITEM {|| .T.} ;
		MULTI ;
		SORT ;
		ON RIGHT CLICK {|| .T.}

Return
