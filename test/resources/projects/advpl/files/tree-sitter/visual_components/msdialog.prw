// Non-functional sources. For testing purposes only.
// Componente visual MSDialog pela sintaxe de comando (DEFINE MSDIALOG, ACTIVATE MSDIALOG).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcMSDialog()
	Local oFont
	Local oBrush
	Local oIcon
	Local oDlg
	Local lConfirm  := .F.

	// MSDialog
	/* sigawin.ch:
	   #xcommand DEFINE MSDIALOG <oDlg> ;
	                    [ <resource: NAME, RESNAME, RESOURCE> <cResName> ] ;
	                    [ TITLE <cTitle> ] ;
	                    [ FROM <nTop>, <nLeft> TO <nBottom>, <nRight> ] ;
	                    [ <lib: LIBRARY, DLL> <hResources> ] ;
	                    [ <vbx: VBX> ] ;
	                    [ STYLE <nStyle> ] ;
	                    [ <color: COLOR, COLORS> <nClrText> [,<nClrBack> ] ] ;
	                    [ BRUSH <oBrush> ] ;
	                    [ <of: WINDOW, DIALOG, OF> <oWnd> ] ;
	                    [ <pixel: PIXEL> ] ;
	                    [ ICON <oIco> ] ;
	                    [ FONT <oFont> ] ;
	                    [ <status: STATUS> ]
	*/
	DEFINE MSDIALOG oDlg ;
		RESOURCE "DLG" ;
		TITLE "Visual components" ;
		FROM 000, 000 TO 600, 800 ;
		LIBRARY 0 ;
		VBX ;
		STYLE 0 ;
		COLOR CLR_BLACK, CLR_WHITE ;
		BRUSH oBrush ;
		OF oMainWnd ;
		PIXEL ;
		ICON oIcon ;
		FONT oFont ;
		STATUS

	/* sigawin.ch:
	   #xcommand ACTIVATE MSDIALOG <oDlg> ;
	                    [ <center: CENTER, CENTERED> ] ;
	                    [ <NonModal: NOWAIT, NOMODAL> ] ;
	                    [ WHEN <uWhen> ] ;
	                    [ VALID <uValid> ] ;
	                    [ ON [ LEFT ] CLICK <uClick> ] ;
	                    [ ON INIT <uInit> ] ;
	                    [ ON MOVE <uMoved> ] ;
	                    [ ON PAINT <uPaint> ] ;
	                    [ ON RIGHT CLICK <uRClicked> ]
	*/
	ACTIVATE MSDIALOG oDlg ;
		CENTERED ;
		NOMODAL ;
		WHEN .T. ;
		VALID lConfirm ;
		ON LEFT CLICK {|| .T.} ;
		ON INIT {|| .T.} ;
		ON MOVE {|| .T.} ;
		ON PAINT {|| .T.} ;
		ON RIGHT CLICK {|| .T.}

Return
