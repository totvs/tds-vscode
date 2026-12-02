// Non-functional sources. For testing purposes only.
// Componente visual TBtnBmp pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBtnBmpOutOfOrder()
	Local oDlg
	Local oBar
	Local oBtnBmp
	Local oBarButton

	// BTNBMP: GROUP, OF, SIZE e RESOURCE (inverso do #xcommand)
	@ 010, 010 BTNBMP oBtnBmp ;
		GROUP ;
		OF oDlg ;
		SIZE 025, 025 ;
		RESOURCE "OK"

	// DEFINE BUTTON: NOBORDER, PROMPT, ACTION e OF (inverso do #xcommand)
	DEFINE BUTTON oBarButton ;
		NOBORDER ;
		PROMPT "Save" ;
		ACTION MsgInfo("Save", "Info") ;
		OF oBar

Return
