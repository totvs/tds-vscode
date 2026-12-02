// Non-functional sources. For testing purposes only.
// Componente visual TButton pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTButtonOutOfOrder()
	Local oDlg
	Local oButton
	Local oResButton

	// BUTTON: CANCEL, PIXEL, OF e SIZE (inverso do #xcommand)
	@ 010, 010 BUTTON oButton PROMPT "OK" ;
		CANCEL ;
		PIXEL ;
		OF oDlg ;
		SIZE 040, 012

	// BUTTON RESOURCE: PIXEL, OF, SIZE e FILE (inverso do #xcommand)
	@ 050, 010 BUTTON oResButton RESOURCE "OK" ;
		PIXEL ;
		OF oDlg ;
		SIZE 012, 012 ;
		FILE "ok.bmp"

Return
