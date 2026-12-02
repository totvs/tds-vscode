// Non-functional sources. For testing purposes only.
// Componente visual TScrollBox pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBoxOptional()
	Local oDlg
	Local oScrollBox

	// SCROLLBOX com 3 opcionais na ordem do #xcommand: VERTICAL, SIZE e OF
	@ 010, 010 SCROLLBOX oScrollBox ;
		VERTICAL ;
		SIZE 060, 100 ;
		OF oDlg

Return
