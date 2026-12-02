// Non-functional sources. For testing purposes only.
// Componente visual TButton pela sintaxe de comando (@ BUTTON, @ BUTTON RESOURCE).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTButton()
	Local oFont
	Local oDlg
	Local oButton
	Local oResButton
	Local lConfirm  := .F.

	// TButton
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> BUTTON [ <oBtn> PROMPT ] <cCaption> ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ ACTION <uAction> ] ;
	        [ <default: DEFAULT> ] ;
	        [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ <help:HELP, HELPID, HELP ID> <nHelpId> ] ;
	        [ FONT <oFont> ] ;
	        [ <pixel: PIXEL> ] ;
	        [ <design: DESIGN> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <update: UPDATE> ] ;
	        [ WHEN <WhenFunc> ] ;
	        [ VALID <uValid> ] ;
	        [ <lCancel: CANCEL> ]
	*/
	@ 080, 005 BUTTON oButton ;
		PROMPT "&Confirm" ;
		SIZE 040, 012 ;
		ACTION (lConfirm := .T., oDlg:End()) ;
		DEFAULT ;
		OF oDlg ;
		HELPID 3 ;
		FONT oFont ;
		PIXEL ;
		DESIGN ;
		MESSAGE "Confirm" ;
		UPDATE ;
		WHEN .T. ;
		VALID .T. ;
		CANCEL

	// TButton (bitmap de resource)
	/* sigawin.ch:
	   #xcommand @ <nRow>, <nCol> BUTTON [<oBtn>] RESOURCE [ <cResName1> [,<cResName2>] ] ;
	                    [ <file: FILE, FILENAME, DISK> <cBmpFile1> [,<cBmpFile2>] ] ;
	                    [ SIZE <nWidth>, <nHeight> ] ;
	                    [ ACTION <uAction,...> ] ;
	                    [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	                    [ MESSAGE <cMsg> ] ;
	                    [ WHEN <uWhen> ] ;
	                    [ <adjust: ADJUST> ] ;
	                    [ UPDATE <lUpdate> ] ;
	                    [ <pixel: PIXEL> ]
	*/
	@ 080, 050 BUTTON oResButton ;
		RESOURCE "OK", "OK_DIS" ;
		FILE "ok.bmp", "ok_dis.bmp" ;
		SIZE 012, 012 ;
		ACTION MsgInfo("Resource button", "Info") ;
		OF oDlg ;
		MESSAGE "Resource" ;
		WHEN .T. ;
		ADJUST ;
		UPDATE .T. ;
		PIXEL

Return
