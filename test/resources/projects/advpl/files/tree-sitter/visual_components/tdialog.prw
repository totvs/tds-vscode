// Non-functional sources. For testing purposes only.
// Componente visual TDialog pela sintaxe de comando (DEFINE DIALOG, ACTIVATE DIALOG).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTDialog()
	Local oWnd
	Local oDialog

	// TDialog
	/* dialog.ch:
	   #xcommand DEFINE DIALOG <oDlg> ;
	                [ <resource: NAME, RESNAME, RESOURCE> <cResName> ] ;
	                [ TITLE <cTitle> ] ;
	                [ FROM <nTop>, <nLeft> TO <nBottom>, <nRight> ] ;
	                [ SIZE <nWidth>, <nHeight> ] ;
	                [ <lib: LIBRARY, DLL> <hResources> ] ;
	                [ <vbx: VBX> ] ;
	                [ STYLE <nStyle> ] ;
	                [ <color: COLOR, COLORS> <nClrText> [,<nClrBack> ] ] ;
	                [ BRUSH <oBrush> ] ;
	                [ <of: WINDOW, DIALOG, OF> <oWnd> ] ;
	                [ <pixel: PIXEL> ] ;
	                [ ICON <oIco> ] ;
	                [ FONT <oFont> ] ;
	                [ <help: HELP, HELPID> <nHelpId> ]
	*/
	DEFINE DIALOG oDialog ;
		RESOURCE "DLG" ;
		TITLE "Dialog" ;
		FROM 000, 000 TO 200, 300 ;
		SIZE 300, 200 ;
		LIBRARY 0 ;
		VBX ;
		STYLE 0 ;
		COLOR CLR_BLACK, CLR_WHITE ;
		OF oWnd ;
		PIXEL ;
		HELPID 11

	/* dialog.ch:
	   #xcommand ACTIVATE DIALOG <oDlg> ;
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
	ACTIVATE DIALOG oDialog ;
		CENTERED ;
		NOMODAL ;
		WHEN .T. ;
		VALID .T. ;
		ON LEFT CLICK {|| .T.} ;
		ON INIT {|| .T.} ;
		ON MOVE {|| .T.} ;
		ON PAINT {|| .T.} ;
		ON RIGHT CLICK {|| .T.}

Return
