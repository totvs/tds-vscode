// Non-functional sources. For testing purposes only.
// Componente visual TBtnBmp pela sintaxe de comando (@ BTNBMP, DEFINE BUTTON).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBtnBmp()
	Local oFont
	Local oDlg
	Local oBtnBmp
	Local oBar
	Local oBarButton

	// TBtnBmp
	/* protheus.ch:
	   #xcommand @ <nRow>, <nCol> BTNBMP [<oBtn>] ;
	        [ <resource: NAME, RESNAME, RESOURCE> <cResName1> [,<cResName2>] ] ;
	        [ <file: FILE, FILENAME, DISK> <cBmpFile1> [,<cBmpFile2>] ] ;
	        [ SIZE <nWidth>, <nHeight> ] ;
	        [ ACTION <uAction,...> ] ;
	        [ <of:OF, WINDOW, DIALOG> <oWnd> ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ WHEN <uWhen> ] ;
	        [ <adjust: ADJUST> ] ;
	        [ <lUpdate: UPDATE> ] ;
	        [ <lGroup: GROUP> ]
	*/
	@ 080, 070 BTNBMP oBtnBmp ;
		RESOURCE "OK", "OK_DIS" ;
		FILE "ok.bmp", "ok_dis.bmp" ;
		SIZE 025, 025 ;
		ACTION MsgInfo("BtnBmp", "Info") ;
		OF oDlg ;
		MESSAGE "BtnBmp" ;
		WHEN .T. ;
		ADJUST ;
		UPDATE ;
		GROUP

	// TBtnBmp (botao da TBar)
	/* protheus.ch:
	   #xcommand DEFINE BUTTON [ <oBtn> ] ;
	        [ <bar: OF, BUTTONBAR > <oBar> ] ;
	        [ <resource: NAME, RESNAME, RESOURCE> <cResName1> ;
	      [,<cResName2>[,<cResName3>] ] ] ;
	        [ <file: FILE, FILENAME, DISK> <cBmpFile1> ;
	      [,<cBmpFile2>[,<cBmpFile3>] ] ] ;
	        [ <action:ACTION,EXEC> <uAction,...> ] ;
	        [ <group: GROUP > ] ;
	        [ MESSAGE <cMsg> ] ;
	        [ <adjust: ADJUST > ] ;
	        [ WHEN <WhenFunc> ] ;
	        [ TOOLTIP <cToolTip> ] ;
	        [ <lPressed: PRESSED> ] ;
	        [ ON DROP <bDrop> ] ;
	        [ AT <nPos> ] ;
	        [ PROMPT <cPrompt> ] ;
	        [ FONT <oFont> ] ;
	        [ <lNoBorder: NOBORDER> ]
	*/
	DEFINE BUTTON oBarButton ;
		OF oBar ;
		RESOURCE "SAVE" ;
		FILE "save.bmp" ;
		ACTION MsgInfo("Save", "Info") ;
		GROUP ;
		MESSAGE "Save" ;
		ADJUST ;
		WHEN .T. ;
		TOOLTIP "Save" ;
		PRESSED ;
		ON DROP {|| .T.} ;
		AT 1 ;
		PROMPT "Save" ;
		FONT oFont ;
		NOBORDER

Return
