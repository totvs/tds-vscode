// Non-functional sources. For testing purposes only.
// Componente visual TButton pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTButtonOptional()
	Local oDlg
	Local oButton
	Local oResButton

	// BUTTON com 3 opcionais na ordem do #xcommand: SIZE, ACTION e OF
	@ 010, 010 BUTTON oButton PROMPT "OK" ;
		SIZE 040, 012 ;
		ACTION MsgInfo("OK", "Info") ;
		OF oDlg

	// BUTTON RESOURCE com 3 opcionais na ordem do #xcommand: FILE, SIZE e OF
	@ 050, 010 BUTTON oResButton RESOURCE "OK" ;
		FILE "ok.bmp" ;
		SIZE 012, 012 ;
		OF oDlg

Return
