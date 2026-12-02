// Non-functional sources. For testing purposes only.
// Componente visual TWBrowse pela sintaxe de comando (@ LISTBOX FIELDS).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTWBrowse()
	Local oFont
	Local oCursor
	Local oDlg
	Local oBrowse
	Local aFields   := {"A1_COD", "A1_NOME"}

	// TWBrowse
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> LISTBOX [ <oBrw> ] FIELDS [<Flds,...>] ;
	         [ ALIAS <cAlias> ] ;
	         [ <sizes:FIELDSIZES, SIZES, COLSIZES> <aColSizes,...> ] ;
	         [ <head:HEAD,HEADER,HEADERS,TITLE> <aHeaders,...> ] ;
	         [ SIZE <nWidth>, <nHeigth> ] ;
	         [ <dlg:OF,DIALOG> <oDlg> ] ;
	         [ SELECT <cField> FOR <uValue1> [ TO <uValue2> ] ] ;
	         [ ON CHANGE <uChange> ] ;
	         [ ON [ LEFT ] CLICK <uLClick> ] ;
	         [ ON [ LEFT ] DBLCLICK <uLDblClick> ] ;
	         [ ON RIGHT CLICK <uRClick> ] ;
	         [ FONT <oFont> ] ;
	         [ CURSOR <oCursor> ] ;
	         [ <color: COLOR, COLORS> <nClrFore> [,<nClrBack>] ] ;
	         [ MESSAGE <cMsg> ] ;
	         [ <update: UPDATE> ] ;
	         [ <pixel: PIXEL> ] ;
	         [ WHEN <uWhen> ] ;
	         [ <design: DESIGN> ] ;
	         [ VALID <uValid> ] ;
	         [ ACTION <uAction,...> ]
	*/
	@ 115, 070 LISTBOX oBrowse FIELDS aFields[1], aFields[2] ;
		ALIAS "SA1" ;
		FIELDSIZES 050, 100 ;
		HEADERS "Code", "Name" ;
		SIZE 200, 060 ;
		OF oDlg ;
		SELECT "A1_FILIAL" FOR xFilial("SA1") TO xFilial("SA1") ;
		ON CHANGE {|| .T.} ;
		ON CLICK {|| .T.} ;
		ON DBLCLICK {|| .T.} ;
		ON RIGHT CLICK {|| .T.} ;
		FONT oFont ;
		CURSOR oCursor ;
		COLOR CLR_BLACK, CLR_WHITE ;
		MESSAGE "Browse" ;
		UPDATE ;
		PIXEL ;
		WHEN .T. ;
		DESIGN ;
		VALID .T. ;
		ACTION {|| .T.}

Return
