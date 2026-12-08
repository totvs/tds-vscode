// Non-functional sources. For testing purposes only.
// Componente visual SButton pela sintaxe de comando (DEFINE SBUTTON).

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcSButton()
	Local oDlg
	Local oSButton
	Local lConfirm  := .F.

	// SButton
	/* sigawin.ch:
	   #xcommand DEFINE SBUTTON [ <oBtn> ] ;
	                    [ FROM <nTop>,<nLeft> ] ;
	                    [ TYPE <nType> ] ;
	                    [ <action:ACTION,EXEC> <uAction> ] ;
	                    [ OF <oWnd> ] ;
	                    [ <mode: ENABLE > ] ;
	                    [ ONSTOP <cMsg> ] ;
	                    [ WHEN     <uWhen>]
	*/
	DEFINE SBUTTON oSButton ;
		FROM 510, 005 ;
		TYPE 1 ;
		ACTION (lConfirm := .T., oDlg:End()) ;
		OF oDlg ;
		ENABLE ;
		ONSTOP "Confirm" ;
		WHEN .T.

Return
