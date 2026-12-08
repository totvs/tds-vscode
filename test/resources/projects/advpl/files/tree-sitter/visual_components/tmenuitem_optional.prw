// Non-functional sources. For testing purposes only.
// Componente visual TMenuItem pela sintaxe de comando: 2 ou 3 parametros opcionais na ordem do #xcommand.

#include "protheus.ch"
#include "folder.ch"
#include "ptmenu.ch"
#include "msgraphi.ch"

User Function VcTMenuItemOptional()
	Local oMenu
	Local oMenuItem

	MENU oMenu
		// MENUITEM com 3 opcionais na ordem do #xcommand: MESSAGE, ACTION e OF
		MENUITEM oMenuItem PROMPT "&Open" ;
			MESSAGE "Open" ;
			ACTION MsgInfo("Open", "Info") ;
			OF oMenu
	ENDMENU

Return
