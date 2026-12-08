// Non-functional sources. For testing purposes only.
// Componente visual TMenuItem pela sintaxe de comando: parametros opcionais em ordem diferente da do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuItemOutOfOrder()
	Local oMenu
	Local oMenuItem

	MENU oMenu
		// MENUITEM: WHEN, OF, ACTION e CHECKED (inverso do #xcommand)
		MENUITEM oMenuItem PROMPT "&Open" ;
			WHEN .T. ;
			OF oMenu ;
			ACTION MsgInfo("Open", "Info") ;
			CHECKED
	ENDMENU

Return
