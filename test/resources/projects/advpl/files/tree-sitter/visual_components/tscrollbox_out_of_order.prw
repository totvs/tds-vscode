// Non-functional sources. For testing purposes only.
// Componente visual TScrollBox pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTScrollBoxOutOfOrder()
	Local oDlg
	Local oScrollBox

	// SCROLLBOX: BORDER, OF, SIZE e HORIZONTAL (inverso do #xcommand)
	@ 010, 010 SCROLLBOX oScrollBox ;
		BORDER ;
		OF oDlg ;
		SIZE 060, 100 ;
		HORIZONTAL

Return
