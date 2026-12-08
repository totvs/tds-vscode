// Non-functional sources. For testing purposes only.
// Componente visual TBtnBmp pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTBtnBmpOptional()
	Local oBar
	Local oBtnBmp
	Local oBarButton

	// BTNBMP com 3 opcionais na ordem do #xcommand: RESOURCE, SIZE e ACTION
	@ 010, 010 BTNBMP oBtnBmp ;
		RESOURCE "OK" ;
		SIZE 025, 025 ;
		ACTION MsgInfo("BtnBmp", "Info")

	// DEFINE BUTTON com 3 opcionais na ordem do #xcommand: OF, RESOURCE e ACTION
	DEFINE BUTTON oBarButton ;
		OF oBar ;
		RESOURCE "SAVE" ;
		ACTION MsgInfo("Save", "Info")

Return
