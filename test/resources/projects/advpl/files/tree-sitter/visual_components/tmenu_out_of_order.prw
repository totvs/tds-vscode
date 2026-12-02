// Non-functional sources. For testing purposes only.
// Componente visual TMenu pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuOutOfOrder()
	Local oDlg
	Local oMenu

	// MENU: OF, SIZE e POPUP (inverso do #xcommand)
	MENU oMenu ;
		OF oDlg ;
		SIZE 100, 100 ;
		POPUP
	ENDMENU

	// ACTIVATE POPUP: OF e AT (inverso do #xcommand)
	ACTIVATE POPUP oMenu ;
		OF oDlg ;
		AT 010, 010

Return
